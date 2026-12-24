// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchTemplateCpuOption({
  required final pulumi.Input<String> amdSevSnp,
  required final pulumi.Input<int> coreCount,
  required final pulumi.Input<String> nestedVirtualization,
  required final pulumi.Input<int> threadsPerCore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amdSevSnp': amdSevSnp,
      'coreCount': coreCount,
      'nestedVirtualization': nestedVirtualization,
      'threadsPerCore': threadsPerCore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amdSevSnp: pulumi.decodeInput(map['amdSevSnp'], pulumi.decodeString),
      coreCount: pulumi.decodeInput(map['coreCount'], pulumi.decodeInt),
      nestedVirtualization: pulumi.decodeInput(
        map['nestedVirtualization'],
        pulumi.decodeString,
      ),
      threadsPerCore: pulumi.decodeInput(
        map['threadsPerCore'],
        pulumi.decodeInt,
      ),
    );
  }
}
