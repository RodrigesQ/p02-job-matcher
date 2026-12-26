import pycountry
from pydantic import BaseModel, ConfigDict, Field, HttpUrl, field_validator, model_validator


class Vacancy(BaseModel):
    model_config = ConfigDict(str_strip_whitespace=True)

    source_name: str = Field(min_length=1)
    source_id: str = Field(min_length=1)
    title: str = Field(min_length=1)
    company: str = Field(min_length=1)
    country_code: str

    location: str | None = None
    description: str | None = None
    url: HttpUrl | None = None

    salary_min: float | None = Field(default=None, ge=0)
    salary_max: float | None = Field(default=None, ge=0)

    @field_validator("country_code")
    @classmethod
    def validate_country_code(cls, value: str) -> str:
        code = value.upper()
        if pycountry.countries.get(alpha_2=code) is None:
            raise ValueError("country_code must be a valid ISO 3166-1 alpha-2 code")
        return code

    @model_validator(mode="after")
    def validate_salary_range(self):
        if (
            self.salary_min is not None
            and self.salary_max is not None
            and self.salary_min > self.salary_max
        ):
            raise ValueError("salary_min cannot exceed salary_max")
        return self
