// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SingleNodeVirtualInstanceSingleServerConfigurationVirtualMachineResourceNamesDataDisk({
  /// A list of full names of Data Disks per Volume. Changing this forces a new resource to be created.
  required final pulumi.Input<List<String>> names,

  /// The name of the Volume. The only possible value is `default`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'names': names, 'volumeName': volumeName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      names: pulumi.decodeInput(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      volumeName: pulumi.decodeInput(map['volumeName'], pulumi.decodeString),
    );
  }
}
