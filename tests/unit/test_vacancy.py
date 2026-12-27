import pytest
from pydantic import ValidationError

from job_matcher.domain.vacancy import Vacancy


def test_creates_vacancy_with_required_fields():
    vacancy = Vacancy(
        source_name="NVA",
        source_id="12345",
        title="Python Developer",
        company="Example SIA",
        country_code="LV",
    )
    assert vacancy.title == "Python Developer"
    assert vacancy.company == "Example SIA"
    assert vacancy.country_code == "LV"


def test_optional_fields_can_be_omitted():
    vacancy = Vacancy(
        source_name="NVA",
        source_id="12345",
        title="Python Developer",
        company="Example SIA",
        country_code="LV",
    )
    assert vacancy.location is None
    assert vacancy.description is None
    assert vacancy.url is None


def test_rejects_missing_required_fields():
    with pytest.raises(ValidationError):
        Vacancy(source_name="NVA", source_id="12345")


@pytest.mark.parametrize("country_code", ["XX", "ZZ", "LAT", "428"])
def test_rejects_invalid_country_code(country_code):
    with pytest.raises(ValidationError):
        Vacancy(
            source_name="NVA",
            source_id="12345",
            title="Python Developer",
            company="Example SIA",
            country_code=country_code,
        )


def test_normalizes_lowercase_country_code():
    vacancy = Vacancy(
        source_name="NVA",
        source_id="12345",
        title="Python Developer",
        company="Example SIA",
        country_code="lv",
    )
    assert vacancy.country_code == "LV"


def test_rejects_negative_salary():
    with pytest.raises(ValidationError):
        Vacancy(
            source_name="NVA",
            source_id="12345",
            title="Python Developer",
            company="Example SIA",
            country_code="LV",
            salary_min=-100,
        )


def test_rejects_salary_min_greater_than_max():
    with pytest.raises(ValidationError):
        Vacancy(
            source_name="NVA",
            source_id="12345",
            title="Python Developer",
            company="Example SIA",
            country_code="LV",
            salary_min=3000,
            salary_max=2000,
        )
