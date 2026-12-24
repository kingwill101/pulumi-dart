// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxIntentParameter({
  /// The entity type of the parameter.
  /// Format: projects/-/locations/-/agents/-/entityTypes/&lt;System Entity Type ID&gt; for system entity types (for example, projects/-/locations/-/agents/-/entityTypes/sys.date), or projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;/entityTypes/&lt;Entity Type ID&gt; for developer entity types.
  required final pulumi.Input<String> entityType,

  /// The unique identifier of the parameter. This field is used by training phrases to annotate their parts.
  required final pulumi.Input<String> id,

  /// Indicates whether the parameter represents a list of values.
  final pulumi.Input<bool?>? isList,

  /// Indicates whether the parameter content should be redacted in log. If redaction is enabled, the parameter content will be replaced by parameter name during logging.
  /// Note: the parameter content is subject to redaction if either parameter level redaction or entity type level redaction is enabled.
  final pulumi.Input<bool?>? redact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityType': entityType,
      'id': id,
      'isList': ?isList,
      'redact': ?redact,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityType: pulumi.decodeInput(map['entityType'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isList: pulumi.decodeOptionalInput(map['isList'], pulumi.decodeBool),
      redact: pulumi.decodeOptionalInput(map['redact'], pulumi.decodeBool),
    );
  }
}
