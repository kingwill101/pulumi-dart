// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'free_instance_metadata_expire_behavior.dart';

/// Free instance specific metadata that is kept even after an instance has been upgraded for tracking purposes.
class const FreeInstanceMetadata({
  /// Specifies the expiration behavior of a free instance. The default of ExpireBehavior is `REMOVE_AFTER_GRACE_PERIOD`. This can be modified during or after creation, and before expiration.
  final pulumi.Input<FreeInstanceMetadataExpireBehavior?>? expireBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expireBehavior':
          ?pulumi.Input.mapOptionalInputValue<
            FreeInstanceMetadataExpireBehavior,
            String
          >(expireBehavior, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expireBehavior: pulumi.decodeEnumOptionalInput(
        map['expireBehavior'],
        FreeInstanceMetadataExpireBehavior.fromValue,
      ),
    );
  }
}
