# Welcome on the Logfile Handler


_Only used internally for the moment_ We provide no support to this module :warning:

:rotating_light: Please read internal report if you need to code on this application :rotating_light:


## Installation

### Prerequisites
- Python 3.11 or higher
- Docker and Docker Compose (for containerized setup)

### Local Development Setup
1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd Sohyloha
   ```

2. Create a virtual environment:
   ```bash
   python -m venv venv
   ```

3. Activate the virtual environment:
   ```bash
   source ./venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

4. Install Poetry in the virtual environment:
   ```bash
   pip install poetry
   ```

5. Configure Poetry to use the virtual environment:
   ```bash
   poetry config virtualenvs.create false
   ```

6. Install dependencies:
   ```bash
   poetry install
   ```

### Docker Setup
1. Build and run with Docker Compose:
   ```bash
   docker-compose up --build
   ```

   The application will be available at `http://localhost:5080`.

## Running the Application

### Locally
With the virtual environment activated:
```bash
uvicorn main:app --host 0.0.0.0 --port 5080 --reload
```

### With Docker
The application starts automatically when using `docker-compose up`.

## Entrypoint to the logfiles

### Receive loglines

Via http requests, the CubiX are sending log file information to this endpoint

The application stores the piped log-lines into files, filtered by IP and date.

In case of long logfiles, we cap maximum logfile size to 100Mb and provide file rotations up to 100 log files of 100MB per day.

### Serve the files

The files can be accessed via ssh on the server end. Filtered by IP and date.


### Expose lines of the logfiles

We provide browsing of the log files up to 100 lines per log. Of course the 100th latest lines to provide latest state of the device.


# Dependabot creating PR when modules have updates


:warning: **Disclaimer: The machine have the last known IP to do the Http stream of loglines, and it will need to evolve if we open to public http requests**   :warning:

### Receive loglines

Via http requests, the CubiX are sending log file information to this endpoint

The application stores the piped log-lines into files, filtered by IP and date.

In case of long logfiles, we cap maximum logfile size to 100Mb and provide file rotations up to 100 log files of 100MB per day.

### Serve the files

The files can be accessed via ssh on the server end. Filtered by IP and date.


### Expose lines of the logfiles

We provide browsing of the log files up to 100 lines per log. Of course the 100th latest lines to provide latest state of the device.


# Dependabot creating PR when modules have updates


:warning: **Disclaimer: The machine have the last known IP to do the Http stream of loglines, and it will need to evolve if we open to public http requests**   :warning:
```mermaid
architecture-beta
    group api(cloud)[API]
    service disk1(disk)[Logfiles] in api
    service dashboard(internet)[dashboard] in api
    service server(server)[Service Docker] in api
    
    %% service dashboard(internet)[Dashboard] in api


    group lab(server)[Biolab]
    service CBX003(server)[CBX003] in lab 
    service CBX005(server)[CBX005] in lab

    group vps(internet)[VPS]
    service proxy(server)[Proxy] in vps

    junction junctionCBX
    CBX003:R -- L:junctionCBX
    CBX005:R-- T:junctionCBX
    junctionCBX:R -- L:proxy
    proxy:R -- L:server
    server:T -- B:dashboard
    server:R -- L:disk1
```