// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountMembersResultPolicyResourceGroupScopeObject({
  /// This is a combination of pre-defined resource name and identifier (like Zone ID etc.)
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(key: pulumi.decodeInput(map['key'], pulumi.decodeString));
  }
}
