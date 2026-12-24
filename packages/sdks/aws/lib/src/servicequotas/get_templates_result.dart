// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_templates_template.dart';

/// Result data returned by getTemplates.
class const GetTemplatesResult({
  final String? awsRegion,
  final String? id,

  /// AWS Region to which the template applies.
  final String? region,

  /// A list of quota increase templates for specified region. See `templates`.
  final List<GetTemplatesTemplate>? templates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsRegion': ?awsRegion,
      'id': ?id,
      'region': ?region,
      'templates': ?switch (templates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTemplatesTemplate, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsRegion: pulumi.decodeOptional(map['awsRegion'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      templates: pulumi.decodeOptional(
        map['templates'],
        (value) => pulumi.decodeObjectList(value, GetTemplatesTemplate.fromMap),
      ),
    );
  }
}
