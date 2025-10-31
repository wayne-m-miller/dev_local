#!/usr/bin/env bash

# NOTE: filename CN, w/ spaces replaced with underscores
set -e

cat > /usr/local/share/ca-certificates/DigiCert_Global_Root_CA.crt <<EOS
-----BEGIN CERTIFICATE-----
-----END CERTIFICATE-----
EOS

cat > /usr/local/share/ca-certificates/github-azc-ext-hp-com.crt <<EOS
-----BEGIN CERTIFICATE-----
-----END CERTIFICATE-----
EOS

cat > /usr/local/share/ca-certificates/Hewlett-Packard_Private_Class_2_Certification_Authority.crt <<EOS
-----BEGIN CERTIFICATE-----
-----END CERTIFICATE-----
EOS

cat > /usr/local/share/ca-certificates/HP_Inc_Private_Root_CA.crt <<EOS
-----BEGIN CERTIFICATE-----
-----END CERTIFICATE-----
EOS

cat > /usr/local/share/ca-certificates/HPICLOUD_CORP_Root_Certification_Authority.crt <<EOS
-----BEGIN CERTIFICATE-----
MIIDzzCCAregAwIBAgIQa3dkPiu3OYhHCSdKBzFoQTANBgkqhkiG9w0BAQsFADB6
MRMwEQYKCZImiZPyLGQBGRYDTkVUMRgwFgYKCZImiZPyLGQBGRYISFBJQ0xPVUQx
FDASBgoJkiaJk/IsZAEZFgRDT1JQMTMwMQYDVQQDEypIUElDTE9VRCBDT1JQIFJv
b3QgQ2VydGlmaWNhdGlvbiBBdXRob3JpdHkwHhcNMTUxMTA0MTg0MzI3WhcNMzAx
MTA0MTg1MzE5WjB6MRMwEQYKCZImiZPyLGQBGRYDTkVUMRgwFgYKCZImiZPyLGQB
GRYISFBJQ0xPVUQxFDASBgoJkiaJk/IsZAEZFgRDT1JQMTMwMQYDVQQDEypIUElD
TE9VRCBDT1JQIFJvb3QgQ2VydGlmaWNhdGlvbiBBdXRob3JpdHkwggEiMA0GCSqG
SIb3DQEBAQUAA4IBDwAwggEKAoIBAQC/VFddjlb39Z3Ge7uLtiGNulMWUN2RfSNT
taQ5w6B5DS8TM1TcXrSAQv3eAPGIzDgmJ1xEiaOAnRnGf4HC075cOgoDBcPUCO78
Y/Fncbktjn8bI/zEitSN+FCYA16usiaThJkrCo+fha4+GP6jFkegqjaYfXzM87pd
RVACfC6QHC1TrgFkffsMi6xxdsVE0vkqXo8v5VhVkYm/0lf5PaMxukuRWh1OCR6I
cySzK/DwHpkZS/kUrZ6+1CUk3ByFABcggHvwmZILjd2FQwhf+73u/qQDw/I9KLNx
AFQooYkO57pDUW0ZchsqebbdIZIXiIR35BqI5vVIIqEOSDRF/veDAgMBAAGjUTBP
MAsGA1UdDwQEAwIBhjAPBgNVHRMBAf8EBTADAQH/MB0GA1UdDgQWBBQe6B61rBWX
UBZS/PealPhmwgPtvDAQBgkrBgEEAYI3FQEEAwIBADANBgkqhkiG9w0BAQsFAAOC
AQEARnzcUxWf0B9qxOXpLEcZLqbG6G0YdWhkXmXl3cFHIy2MCfSzm3x2uJWeoQc6
pImvys8shDNTJ3WQBnHlcAnXczeLZilsG2sINL8anpxxh0YcEMlBb51kiS95O7AA
+/qLMtNtWTU2RN6tF+IdABkdaBkF7Yl0As5rkLM6WqeuYF6HxUbTIT6Shf0J7R1m
CIQWEce9wYbNe3w+TVxj++LJld/8i2oKv26LJHQORGXtHR5JfV1ylVdiDq0CGE6Y
g6Pg+jtBtepaNqRFD4deaIYPZ/EWm8Uq0CpuB6S80cjyHIyhP4ez1J1whUAPne6M
3bpRP5EuhjA/2sI+Sh2G+i5S/w==
-----END CERTIFICATE-----
EOS

cat > /usr/local/share/ca-certificates/HPICORP_Root_Certification_Authority.crt <<EOS
-----BEGIN CERTIFICATE-----
-----END CERTIFICATE-----
EOS

# includes: HP-Inc_Private_TSL_CA.crt

cat > /usr/local/share/ca-certificates/DigiCert_SHA2_Secure_Server_CA.crt <<EOS
-----BEGIN CERTIFICATE-----
-----END CERTIFICATE-----
EOS

cat > /usr/local/share/ca-certificates/HP_Inc_Private_SSL_CA.crt <<EOS
-----BEGIN CERTIFICATE-----
-----END CERTIFICATE-----
EOS

cat > /usr/local/share/ca-certificates/HPI_CORP_Mobility_Certificate_Authority-M1.crt <<EOS
-----BEGIN CERTIFICATE-----
-----END CERTIFICATE-----
EOS

cat > /usr/local/share/ca-certificates/Symantec_Class_3_ECC_256_bit_SSL_CA_-_G2.crt <<EOS
-----BEGIN CERTIFICATE-----
-----END CERTIFICATE-----
EOS

cat > /usr/local/share/ca-certificates/Symantec_Class_3_EV_SSL_CA_-_G3.crt <<EOS
-----BEGIN CERTIFICATE-----
-----END CERTIFICATE-----
EOS

cat > /usr/local/share/ca-certificates/Symantic_Class_3_Secure_Server_CA_-_G4.crt <<EOS
-----BEGIN CERTIFICATE-----
-----END CERTIFICATE-----
EOS

cat > /usr/local/share/ca-certificates/Symantic_Class_3_Secure_Server_SHA256_SSL_CA.crt <<EOS
-----BEGIN CERTIFICATE-----
-----END CERTIFICATE-----
EOS

update-ca-certificates
