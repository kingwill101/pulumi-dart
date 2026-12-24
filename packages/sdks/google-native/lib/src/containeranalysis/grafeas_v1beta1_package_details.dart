// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'installation_containeranalysis_v1beta1.dart';

/// Details of a package occurrence.
class const GrafeasV1beta1PackageDetails({
  /// Where the package was installed.
  required final pulumi.Input<InstallationContaineranalysisV1beta1>
  installation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'installation':
          pulumi.Input.mapInputValue<
            InstallationContaineranalysisV1beta1,
            Map<String, dynamic>
          >(installation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      installation: pulumi.decodeObjectInput(
        map['installation'],
        InstallationContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
