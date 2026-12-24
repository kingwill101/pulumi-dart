// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DocumentNote represents an SPDX Document Creation Information section: https://spdx.github.io/spdx-spec/2-document-creation-information/
class const DocumentNoteResponseContaineranalysisV1beta1({
  /// Compliance with the SPDX specification includes populating the SPDX fields therein with data related to such fields ("SPDX-Metadata")
  required final pulumi.Input<String> dataLicence,

  /// Provide a reference number that can be used to understand how to parse and interpret the rest of the file
  required final pulumi.Input<String> spdxVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataLicence': dataLicence,
      'spdxVersion': spdxVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataLicence: pulumi.decodeInput(map['dataLicence'], pulumi.decodeString),
      spdxVersion: pulumi.decodeInput(map['spdxVersion'], pulumi.decodeString),
    );
  }
}
