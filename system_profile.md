# System Profile

## Workstation Specifications

The following hardware and operating-system details were collected from this laptop using Windows PowerShell. They describe the physical Windows workstation, not a Linux virtual machine.

| Component | Specification |
|---|---|
| CPU model | AMD Ryzen 7 170 with Radeon Graphics |
| CPU cores | 8 cores (16 logical processors) |
| Total RAM | 15.32 GB |
| Available RAM | 6.8 GB free RAM at the time of collection |
| Primary storage | 476.94 GB |
| Storage type | SSD |
| Storage model | PHISON EM280512GHCV7-PE27TAS |
| Operating system | Windows 10 Home Single Language |
| Windows version | 2009 |
| OS build | 26300 |

### Commands used to collect the Windows workstation details

```powershell
Get-CimInstance Win32_Processor |
Select-Object Name, NumberOfCores, NumberOfLogicalProcessors

Get-CimInstance Win32_ComputerSystem |
Select-Object @{N="Total RAM (GB)";E={[math]::Round($_.TotalPhysicalMemory/1GB,2)}}

Get-CimInstance Win32_OperatingSystem |
Select-Object @{N="Free RAM (GB)";E={[math]::Round($_.FreePhysicalMemory/1MB,2)}}

Get-PhysicalDisk |
Select-Object FriendlyName, MediaType,
@{N="Size (GB)";E={[math]::Round($_.Size/1GB,2)}}

Get-ComputerInfo |
Select-Object WindowsProductName, WindowsVersion, OsBuildNumber
```

## Linux Command Requirement

The assignment specifically asks for Linux outputs from `lscpu`, `free -h`, `lsblk`, and `uname -a`. Linux is not currently installed on this laptop, so those Linux-specific outputs have **not** been collected. Do not present Windows PowerShell output as if it came from Linux. Use an approved Linux environment (for example, a university lab Linux machine or a Linux virtual environment) to collect and add those outputs if your faculty requires literal Linux command evidence.

## Binary Number Representation

### Decimal 75 to binary

Repeatedly divide by 2 and record each remainder:

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Read the remainders from bottom to top: **75₁₀ = 1001011₂**.

### Binary 110101 to decimal

Use positional weights from right to left:

`110101₂ = (1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)`

`= 32 + 16 + 0 + 4 + 0 + 1 = 53`

Therefore, **110101₂ = 53₁₀**.

### Why computers use binary

Computers use binary because digital electronic circuits can reliably represent and distinguish two stable states, commonly interpreted as 0 and 1.
