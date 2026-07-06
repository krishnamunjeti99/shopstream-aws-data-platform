# Setup notes

- **AWS account:** <account-id>   (from `aws sts get-caller-identity` — never record keys)
- **Region:** ap-south-1 (Mumbai)
- **Tags on every resource:** project=shopstream, env=dev
- **Budget:** $1/month with 80% + 100% email alerts

## Local environment
```bash
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
# or:  make setup
```
