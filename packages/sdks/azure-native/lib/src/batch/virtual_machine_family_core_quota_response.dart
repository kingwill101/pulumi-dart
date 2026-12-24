// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A VM Family and its associated core quota for the Batch account.
class const VirtualMachineFamilyCoreQuotaResponse({
  /// The core quota for the VM family for the Batch account.
  required final pulumi.Input<int> coreQuota,

  /// The Virtual Machine family name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'coreQuota': coreQuota, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreQuota: pulumi.decodeInput(map['coreQuota'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
