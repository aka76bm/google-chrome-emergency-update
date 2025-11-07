# Security Advisory: Chrome Emergency Update

## Executive Summary

Google has released an emergency security update for Chrome addressing multiple critical vulnerabilities, including one zero-day exploit actively being used in attacks.

## Affected Versions

- Chrome versions prior to 120.0.6099.62 (Windows)
- Chrome versions prior to 120.0.6099.62/.63 (Mac/Linux)

## Vulnerability Details

### CVE-2023-7024 - Critical
**Heap Buffer Overflow in WebRTC**
- CVSS Score: 9.8 (Critical)
- Impact: Remote code execution
- Component: WebRTC component

### CVE-2023-7025 - High  
**Type Confusion in V8**
- CVSS Score: 8.8 (High)
- Impact: Remote code execution
- Component: V8 JavaScript engine

## Exploitation Status

- **Active Exploitation**: Confirmed for CVE-2023-7024
- **Attack Vector**: Remote, unauthenticated
- **Complexity**: Low

## Mitigation

### Immediate Actions
1. Update Chrome to latest version immediately
2. Verify update completion
3. Restart browser sessions

### Enterprise Controls
- Deploy updates through enterprise management tools
- Monitor for exploitation attempts
- Consider temporary workarounds if update not possible

## Detection

Use included scripts to verify Chrome version:
```powershell
# Check if vulnerable version is installed
Get-WmiObject -Class Win32_Product | Where-Object {$_.Name -like "*Chrome*"}
```

## References

1. [Google Security Advisory](https://chromereleases.googleblog.com/)
2. [CVE-2023-7024](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-7024)
3. [NIST NVD Entry](https://nvd.nist.gov/vuln/detail/CVE-2023-7024)
