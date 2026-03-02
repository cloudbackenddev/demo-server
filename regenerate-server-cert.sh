#!/bin/bash

# This script regenerates the server certificate signed by the CA

echo "Regenerating server certificate signed by my-downstream-ca..."

# 1. Generate server private key
openssl genrsa -out server.key 2048

# 2. Create a certificate signing request (CSR) for the server
# Use MSYS_NO_PATHCONV to prevent Git Bash from converting the subject path
MSYS_NO_PATHCONV=1 openssl req -new -key server.key \
  -out server.csr \
  -subj "/CN=localhost"

# 3. Sign the CSR with the CA to create the server certificate
openssl x509 -req -in server.csr \
  -CA ca.crt \
  -CAkey ca.key \
  -CAcreateserial \
  -out server.crt \
  -days 365 \
  -sha256

# 4. Verify the certificate chain
echo ""
echo "Verifying server certificate..."
openssl verify -CAfile ca.crt server.crt

# 5. Display certificate details
echo ""
echo "Server certificate details:"
openssl x509 -in server.crt -text -noout | grep -E "(Issuer|Subject):"

echo ""
echo "Done! Server certificate has been regenerated."
echo ""
echo "The server certificate is now signed by: CN=my-downstream-ca"
