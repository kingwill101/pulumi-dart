// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketReplicationConfigurationRuleDestinationAccessControlTranslation({
  /// Replica ownership.
  required final pulumi.Input<String> owner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'owner': owner};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(owner: pulumi.decodeInput(map['owner'], pulumi.decodeString));
  }
}
