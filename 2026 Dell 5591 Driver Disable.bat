:: Dell Latitude 5591
:: 2026/12/19

@echo off

CD "%Temp%"

:: Intel Dynamic Tuning Generic Participant
"%SystemRoot%\System32\reg.exe" ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\ACPI\INT3403\Skin" /v "ConfigFlags" /t "REG_DWORD" /d "1" /f

:: Intel Dynamic Tuning Generic Participant
"%SystemRoot%\System32\reg.exe" ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\ACPI\INT3403\NGFF" /v "ConfigFlags" /t "REG_DWORD" /d "1" /f

:: Intel Dynamic Tuning Generic Participant
"%SystemRoot%\System32\reg.exe" ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\ACPI\INT3403\TMEM" /v "ConfigFlags" /t "REG_DWORD" /d "1" /f

:: Intel Dynamic Tuning Manager
"%SystemRoot%\System32\reg.exe" ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\ACPI\INT3400\2&DABA3FF&2" /v "ConfigFlags" /t "REG_DWORD" /d "1" /f

:: Intel Dynamic Tuning Processor Participant
:: Intel Processor Power and Thermal Controller
"%SystemRoot%\System32\reg.exe" ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\PCI\VEN_8086&DEV_1903&SUBSYS_08191028&REV_07\3&11583659&2&20" /v "ConfigFlags" /t "REG_DWORD" /d "1" /f

:: Intel Dynamic Tuning service
"%SystemRoot%\System32\sc.exe" stop "esifsvc"
"%SystemRoot%\System32\sc.exe" config "esifsvc" "start=disabled"

:: Dell Touchpad
"%SystemRoot%\System32\reg.exe" ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\HID\DELL0819&COL03\5&1530E2EC&0&0002" /v "ConfigFlags" /t "REG_DWORD" /d "1" /f

:: AlpsAlpine HID Monitor Service
"%SystemRoot%\System32\sc.exe" stop "ApHidMonitorService"
"%SystemRoot%\System32\sc.exe" config "ApHidMonitorService" "start=disabled"

:: Intel Storage Middleware Service
"%SystemRoot%\System32\sc.exe" stop "RstMwService"
"%SystemRoot%\System32\sc.exe" config "RstMwService" "start=disabled"

:: Intel DAL Host Interface Service
"%SystemRoot%\System32\sc.exe" stop "jhi_service"
"%SystemRoot%\System32\sc.exe" config "jhi_service" "start=disabled"

:: Intel Management and Security Application Local Management Service
"%SystemRoot%\System32\sc.exe" stop "LMS"
"%SystemRoot%\System32\sc.exe" config "LMS" "start=disabled"

:: Intel ME WMI Provider Registration
"%SystemRoot%\System32\sc.exe" stop "WMIRegistrationService"
"%SystemRoot%\System32\sc.exe" config "WMIRegistrationService" "start=disabled"

:: Intel Content Protection HDCP Service
"%SystemRoot%\System32\sc.exe" stop "cplspcon"
"%SystemRoot%\System32\sc.exe" config "cplspcon" "start=disabled"

:: Intel Content Protection HECI Service
"%SystemRoot%\System32\sc.exe" stop "cphs"
"%SystemRoot%\System32\sc.exe" config "cphs" "start=disabled"

:: Intel Graphics Command Center Service
"%SystemRoot%\System32\sc.exe" stop "igccservice"
"%SystemRoot%\System32\sc.exe" config "igccservice" "start=disabled"

:: Intel HD Graphics Control Panel Service
"%SystemRoot%\System32\sc.exe" stop "igfxCUIService2.0.0.0"
"%SystemRoot%\System32\sc.exe" config "igfxCUIService2.0.0.0" "start=disabled"

:: Realtek Audio Universal Service
"%SystemRoot%\System32\sc.exe" stop "RtkAudioUniversalService"
"%SystemRoot%\System32\sc.exe" config "RtkAudioUniversalService" "start=disabled"

:: End
