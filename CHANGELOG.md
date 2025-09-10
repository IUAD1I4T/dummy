# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [5.5.0] - 2025-09-09
### Updated
* Renamed variable from github_organization to github_org
* Updated github_runner.tf file by moving variable, data, and provider to proper files 
* Updated the default value of the variable `common_account_id`

## [5.4.1] - 2025-09-08
### Updated
* Pass github_organization variable to module runners
* Updated patch version of module "runners"  

## [5.3.6] - 2025-02-14
### Updated
* update vault policy to allow access to identity provider secrets

## [5.3.5] - 2025-02-14
### Added
* internal microfrontend folder added to IAM role for microfrontend runner
* related to https://jira.raiffeisen.ua/wiki/display/UFO/SAD%3A+UFO+Microfrontends

## [5.3.4] - 2025-02-14
### Updated
* sentry module version bumped

## [5.3.3] - 2025-02-03
### Updated
* shared_rds_db updated for postgres 15-17 compatibility

## [5.3.2] - 2025-01-27
### Updated
* sentry module version bumped

## [5.3.1] - 2024-12-18
### Updated
* make sentry optional
* make shared_rds optional

## [5.3.0] - 2024-11-21
### Added
* Updateв ua-tf-kafka-topics and ua-tf-kafka-certificates versions
* Bump kafka provider version for perfomance optimization

## [5.2.1] - 2024-11-21
### Changed
* bump gh_runner nodule

## [5.2.0] - 2024-11-21
### Added
* Added parameter prefixed_consumer_groups for service

## [5.1.2] - 2024-11-20
### Changed
* bump gh_runner nodule

## [5.1.1] - 2024-11-15
### Changed
* bump gh_runner nodule

## [5.1.0] - 2024-11-13
### Changed
* Change terraform version constraint

## [5.0.1] - 2024-10-09
### fix
* Fix sentry organization name

## [5.0.0] - 2024-10-09
### Changed
* Provide compatibility to Portable Platform
* module cleanup (deleted: getport provider, old_kafka resources, minio and old kafka policies in vault)

## [4.1.0] - 2024-10-01
### Delete
* delete getport

## [4.0.0] - 2024-09-30
### Breaking
* update kafka provider secret

## [3.5.10] - 2024-08-21
### Fixed
* update getport tech domain name

## [3.5.9] - 2024-08-21
### Fixed
* update getport module

## [3.5.8] - 2024-08-21
### Add
* add getport

## [3.5.7] - 2024-08-21
### Fixed
* Module ua-tf-kafka-certificates version bumped

## [3.5.6] - 2024-08-16
### Fixed
* Module ua-tf-kafka-certificates version bumped

## [3.5.5] - 2024-08-15
### Fixed
* update sentry module

## [3.5.4] - 2024-08-14
### Fixed
* disabled sentry module 

## [3.5.3] - 2024-08-14
### Fixed
* Module ua-tf-kafka-certificates version bumped

## [3.5.2] - 2024-08-13
### Fixed
* Module ua-tf-kafka-certificates version bumped

## [3.5.1] - 2024-04-05
### Fixed
* Fix sentry ldap provider

## [3.5.0] - 2024-04-05
### Added
* sentry integration

## [3.4.1] - 2024-05-15
### Changed
* Old certificate_authority_arn deleted

## [3.4.0] - 2024-04-05
### Changed
* Added variable for maxTTL for shared RDS temporary credentials

## [3.3.0] - 2024-04-05
### Added
* removed vault secret for shared RDS in /secret/service-internal-secrets location

## [3.2.1] - 2024-03-27
### Fixed
* Vault policy for DB secrets fixed

## [3.2.0] - 2024-03-27
### Added
* added vault secret for shared RDS in /secret/db location

## [3.1.3] - 2024-02-22
### Fixed
* read_only role fixed for shared RDS

## [3.1.2] - 2024-02-21
### Fixed
* roles_name_prefix fixed (added env)


## [3.1.1] - 2023-12-04
### Fixed
* mock `data.github_repository.this.repo_id` for successful plan

## [3.1.0] - 2023-11-01
### Added
* Conditional creation of iam role for microfrontends

## [3.0.7] - 2023-11-28
### Fix
* Kafka module updated to 1.1.0 - Kafka resources creation order fix

## [3.0.6] - 2023-11-28
### Fix
* Use mocked repo id on first run (https://jira.raiffeisen.ua/jira/browse/AVALANSUPP-13243)

## [3.0.5] - 2023-11-20
### Fix
* Bump module that creates GH runners - fix issue of the first run
  
## [3.0.4] - 2023-10-17
### Fix
* Use new module version for runner that can trigger runners creation not from webhooks

## [3.0.3] - 2023-10-11
### Fix
* Use actual repository ID from data source

## [3.0.2] - 2023-10-11
### Fix
* Use module with proper labels for system tests

## [3.0.1] - 2023-10-11
### Fix
* Use tag for `ua-tf-k8s-cloudops-gh-runners` module

## [3.0.0] - 2023-10-11
### Added
* Use unified TF module for GH action runners creation

## [2.3.0] - 2023-10-04
### Added
* Add abillity to provision AWS Lambda

## [2.2.1] - 2023-10-04
### Fixed
- AVALANSUPP-12448: Fixed count for vault_secret_engine module

## [2.2.0] - 2023-10-04
### Added
- AVALANSUPP-12448: Temporary postgres credentials generation for shared RDS

## [2.1.3] - 2023-09-06
### Added
- DRAIF-3629: Implement generation of PKCS#8 private key during Kafka mTLS certs creation

## [2.1.1] - 2023-08-21
### Added
* Set `Vault` token TTL

## [2.1.0] - 2023-07-04
### Added
* added possibility to create db in shared RDS

## [2.0.0] - 2023-06-26
### Breaking changes
* Module support new PCA
* Default certificate validity is 395 days

## [1.3.0] - 2023-05-18
### Added
* Access to `Vault` secrets from feature namespaces
* Kafka ACLs for feature envs consumer groups
  
## [1.2.2] - 2023-05-02
### Changed
* Add upload results.sarif to the Github Advanced Security

## [1.2.1] - 2023-04-17
### Changed
* Add system tests support

## [1.2.0] - 2023-02-05
### Changed
* Provider configuration from vault secrets

## [1.1.7] - 2023-03-29
### Added
- external service functionality
- revert `kafka_create_certificate` deletion

## [1.1.6] - 2023-03-22
### Added
- consumer groups
### Removed
- default consumer groups

## [1.1.5] - 2023-03-01
### Removed
-  LDAP bot creation disabled

## [1.1.4] - 2023-02-28
### Added
-  default values for var.kafka_topics

## [1.1.6] - 2023-03-20
### Fixed
- Added infra and data namespaces to SA vault role boudning

## [1.1.3] - 2023-02-17
### Fixed
- Added group write access resource

## [1.1.2] - 2023-01-05
### Fixed
- Bound service account name for compatibility with old provisioner

## [1.1.1] - 2023-01-05
### Added
- Compatibility with old provisioner for `Vault` policy and role

## [1.1.0] - 2022-12-06
### Changed
- Bump version of kafka-certificate tf module.
- Creating of kafka acls is conditional now.

## [1.0.0] - 2022-12-06
### Added
- Ability to provide access to kafka topics created by old provisioner

## [0.0.5] - 2022-12-06
### Changed
- Base path where kafka certificates stored

## [0.0.4] - 2022-12-06
### Added
- Switch to kafka certificate creation

## [0.0.3] - 2022-11-07
### Added
- `Kafka` certificate
- `Kafka` topics and access to them

## [0.0.2] - 2022-10-24
### Added
- `Active Directory` bot-user creation.
- `Active Directory` bot-user creadentials sotred in `Vault` 

### Removed
- "keep" `Vault` secret

## [0.0.1] - 2022-10-20
### Added
- Initial version of module with `Vault` part
