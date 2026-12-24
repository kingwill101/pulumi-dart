// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_encryption_customer_managed_encryption_enforcement_config.dart';
import 'get_bucket_encryption_customer_supplied_encryption_enforcement_config.dart';
import 'get_bucket_encryption_google_managed_encryption_enforcement_config.dart';

class const GetBucketEncryption({
  /// If omitted, then new objects with CMEK encryption-type is allowed. If FullyRestricted, then new objects created in this bucket must comply with enforcement config. Changing this has no effect on existing objects; it applies to new objects only.
  required final pulumi.Input<
    List<GetBucketEncryptionCustomerManagedEncryptionEnforcementConfig>
  >
  customerManagedEncryptionEnforcementConfigs,

  /// If omitted, then new objects with CSEK encryption-type is allowed. If FullyRestricted, then new objects created in this bucket must comply with enforcement config. Changing this has no effect on existing objects; it applies to new objects only.
  required final pulumi.Input<
    List<GetBucketEncryptionCustomerSuppliedEncryptionEnforcementConfig>
  >
  customerSuppliedEncryptionEnforcementConfigs,

  /// A Cloud KMS key that will be used to encrypt objects inserted into this bucket, if no encryption method is specified. You must pay attention to whether the crypto key is available in the location that this bucket is created in. See the docs for more details.
  required final pulumi.Input<String> defaultKmsKeyName,

  /// If omitted, then new objects with GMEK encryption-type is allowed. If FullyRestricted, then new objects created in this bucket must comply with enforcement config. Changing this has no effect on existing objects; it applies to new objects only.
  required final pulumi.Input<
    List<GetBucketEncryptionGoogleManagedEncryptionEnforcementConfig>
  >
  googleManagedEncryptionEnforcementConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedEncryptionEnforcementConfigs':
          pulumi.Input.mapInputValue<
            List<GetBucketEncryptionCustomerManagedEncryptionEnforcementConfig>,
            List<Map<String, dynamic>>
          >(
            customerManagedEncryptionEnforcementConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketEncryptionCustomerManagedEncryptionEnforcementConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customerSuppliedEncryptionEnforcementConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetBucketEncryptionCustomerSuppliedEncryptionEnforcementConfig
            >,
            List<Map<String, dynamic>>
          >(
            customerSuppliedEncryptionEnforcementConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketEncryptionCustomerSuppliedEncryptionEnforcementConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultKmsKeyName': defaultKmsKeyName,
      'googleManagedEncryptionEnforcementConfigs':
          pulumi.Input.mapInputValue<
            List<GetBucketEncryptionGoogleManagedEncryptionEnforcementConfig>,
            List<Map<String, dynamic>>
          >(
            googleManagedEncryptionEnforcementConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketEncryptionGoogleManagedEncryptionEnforcementConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedEncryptionEnforcementConfigs: pulumi.decodeInput(
        map['customerManagedEncryptionEnforcementConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketEncryptionCustomerManagedEncryptionEnforcementConfig.fromMap,
        ),
      ),
      customerSuppliedEncryptionEnforcementConfigs: pulumi.decodeInput(
        map['customerSuppliedEncryptionEnforcementConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketEncryptionCustomerSuppliedEncryptionEnforcementConfig
              .fromMap,
        ),
      ),
      defaultKmsKeyName: pulumi.decodeInput(
        map['defaultKmsKeyName'],
        pulumi.decodeString,
      ),
      googleManagedEncryptionEnforcementConfigs: pulumi.decodeInput(
        map['googleManagedEncryptionEnforcementConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketEncryptionGoogleManagedEncryptionEnforcementConfig.fromMap,
        ),
      ),
    );
  }
}
