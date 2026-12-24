// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesHdfsConnectionProperties({
  /// The content of the Hadoop Distributed File System
  /// configuration file (core-site.xml).
  final pulumi.Input<String?>? coreSiteXml,

  /// The technology type of HdfsConnection.
  final pulumi.Input<String?>? technologyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coreSiteXml': ?coreSiteXml,
      'technologyType': ?technologyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreSiteXml: pulumi.decodeOptionalInput(
        map['coreSiteXml'],
        pulumi.decodeString,
      ),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
    );
  }
}
