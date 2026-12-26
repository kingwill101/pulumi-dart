---
name: pulumi-policy-packs
description: Use when writing or testing Pulumi resource validation, stack rules, or remediation in Dart with pulumi_policy.
---

# Author a Dart policy pack

Register rules in a `PolicyPack` entry point. Match the exact resource
token from the target provider version. The following rule covers two
explicit ACL values on one S3 resource type.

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

- Use `validateStackResourcesOfType` for checks spanning multiple resources.
  Use `remediateResourceOfType` only when the rule should change properties.
- Keep the requested enforcement level. Report actionable violations
  without printing entire property maps, which can contain secrets.
- Test matching and unrelated tokens, missing properties, preview unknowns,
  and both compliant and violating inputs. This ACL rule alone cannot
  detect public access granted through a bucket policy.
