# Welcome on the Logfile Handler


_Only used internally for the moment_ We provide no support to this module :warning:

:rotating_light: Please read internal report if you need to code on this application :rotating_light:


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