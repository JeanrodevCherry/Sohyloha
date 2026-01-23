#--------------------------------------------#
#-------------  BASE IMAGE  -----------------#
#--------------------------------------------#
FROM python:3.11.14-bookworm AS BASE

# Install Poetry
RUN pip install poetry

WORKDIR /app
COPY ./pyproject.toml ./poetry.lock* ./
RUN poetry config virtualenvs.create false && poetry install --only main --no-interaction --no-ansi
#---------------------------------------------