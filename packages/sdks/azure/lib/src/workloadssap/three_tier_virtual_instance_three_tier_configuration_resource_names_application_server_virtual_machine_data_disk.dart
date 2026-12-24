// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesApplicationServerVirtualMachineDataDisk({
  /// A list of full names of Data Disks per Volume. Changing this forces a new resource to be created.
  required final pulumi.Input<List<String>> names,

  /// The name of the Volume. Possible values are `default`, `hanaData`, `hanaLog`, `hanaShared` and `usrSap`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Possible value for Application Server and Central Server is `default`.
  ///
  /// &gt; **Note:** Possible values for Database Server are `hanaData`, `hanaLog`, `hanaShared` and `usrSap`.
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
