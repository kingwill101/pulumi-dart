# pulumi_policy

[![pub.dev](https://img.shields.io/pub/v/pulumi_policy.svg)](https://pub.dev/packages/pulumi_policy)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/policy)

[Dart API](https://pub.dev/documentation/pulumi_policy/latest/) · [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)

Pulumi Policy SDK for Dart.

This package is manually maintained from upstream `pulumi-policy` APIs because `pulumi-policy` is not a Pulumi resource provider schema package.

## Agent skill

With `pulumi_policy` as a direct dependency, install the
[pulumi-policy-packs skill](skills/pulumi-policy-packs/SKILL.md) from your project directory.

```bash
dart run skills@ get -p pulumi_policy
```

## Status

- Public policy authoring API surface is available (policy types, validation/remediation helpers, policy/stack argument models).
- Analyzer runtime/server execution for Dart policy packs is implemented.
- Analyzer property decoding follows the official Node.js/Python SDK semantics
  for preview unknowns, secrets, assets, and archives.

## Installation

```sh
dart pub add pulumi_policy
```

## Usage

Register the rule in a policy pack so the analyzer can run it.

```dart
import 'package:pulumi_policy/pulumi_policy.dart';

final policy = ResourceValidationPolicy(
  name: 'no-public-bucket-acl',
  description: 'Disallow public ACL values on S3 buckets.',
  enforcementLevel: .mandatory,
  validateResource: [
    validateResourceOfType<Map<String, Object?>>(
      'aws:s3/bucket:Bucket',
      (bucket, args, reportViolation) {
        final acl = bucket['acl'];
        if (acl == 'public-read' || acl == 'public-read-write') {
          reportViolation('S3 buckets cannot use public ACL values.');
        }
      },
    ),
  ],
);

void main() {
  PolicyPack('bucket-guardrails', .new(policies: [policy]));
}
```

## Templates (macros)

You can treat these helper builders as reusable policy templates/macros:

- `validateResourceOfType<T>()`
- `remediateResourceOfType<T>()`
- `validateRemediateResourceOfType<T>()`
- `validateStackResourcesOfType<T>()`

### Template: resource validation

```dart
final policy = ResourceValidationPolicy(
  name: 'require-tag',
  description: 'Resources must define env tag.',
  enforcementLevel: .mandatory,
  validateResource: [
    validateResourceOfType<Map<String, Object?>>(
      'aws:s3/bucket:Bucket',
      (props, args, reportViolation) {
        final tags = props['tags'];
        if (tags is! Map || !tags.containsKey('env')) {
          reportViolation('Missing required env tag.');
        }
      },
    ),
  ],
);
```

### Template: remediation

```dart
final policy = ResourceValidationPolicy(
  name: 'default-versioning',
  description: 'Enable versioning if omitted.',
  enforcementLevel: EnforcementLevel.remediate,
  remediateResource: remediateResourceOfType<Map<String, Object?>>(
    'aws:s3/bucket:Bucket',
    (props, args) {
      if (props['versioning'] != true) {
        return {'versioning': true};
      }
      return null;
    },
  ),
);
```

### Template: combined validate + remediate

```dart
final callbacks = validateRemediateResourceOfType<Map<String, Object?>>(
  'pkg:index:Thing',
  (props, args, reportViolation) {
    if (props['enabled'] == true) {
      return null;
    }
    reportViolation('Resource remediated to enabled=true.');
    return {'enabled': true};
  },
);

final policy = ResourceValidationPolicy(
  name: 'enforce-enabled',
  description: 'Things should be enabled.',
  enforcementLevel: EnforcementLevel.remediate,
  validateResource: [callbacks.validateResource],
  remediateResource: callbacks.remediateResource,
);
```

### Template: stack-level policy

```dart
final policy = StackValidationPolicy(
  name: 'limit-resources',
  description: 'Maximum 10 buckets per stack.',
  enforcementLevel: .mandatory,
  validateStack: validateStackResourcesOfType<Map<String, Object?>>(
    'aws:s3/bucket:Bucket',
    (resources, args, reportViolation) {
      if (resources.length > 10) {
        reportViolation('Too many buckets in this stack.');
      }
    },
  ),
);
```

## Policy configuration

Policy config is keyed by policy name. Supported value forms:

- shorthand enforcement: `"policy-name": "mandatory"`
- enum-like value: `"policy-name": "disabled"`
- object form: `"policy-name": {"enforcementLevel": "mandatory", ...}`

Any remaining object keys are available in callbacks through
`args.getConfig<Map<String, Object?>>()`.

## Upstream

- Repository: https://github.com/pulumi/pulumi-policy
- Python package path: `sdk/python/lib/pulumi_policy`
- Node package path: `sdk/nodejs/policy`

This Dart implementation is tested independently in the Pulumi Dart
repository because upstream does not contain a generated schema or Dart
package.
