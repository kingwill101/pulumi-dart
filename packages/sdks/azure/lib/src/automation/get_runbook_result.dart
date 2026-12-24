// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRunbook.
class const GetRunbookResult({
  final String? automationAccountName,

  /// The content of the Runbook.
  final String? content,

  /// The description of the Runbook.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Runbook exists.
  final String? location,

  /// The activity-level tracing of the Runbook.
  final int? logActivityTraceLevel,

  /// The Progress log option of the Runbook.
  final bool? logProgress,

  /// The Verbose log option of the Runbook.
  final bool? logVerbose,
  final String? name,
  final String? resourceGroupName,

  /// The type of Runbook.
  final String? runbookType,

  /// A mapping of tags assigned to the Runbook.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': ?automationAccountName,
      'content': ?content,
      'description': ?description,
      'id': ?id,
      'location': ?location,
      'logActivityTraceLevel': ?logActivityTraceLevel,
      'logProgress': ?logProgress,
      'logVerbose': ?logVerbose,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'runbookType': ?runbookType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeOptional(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logActivityTraceLevel: pulumi.decodeOptional(
        map['logActivityTraceLevel'],
        pulumi.decodeInt,
      ),
      logProgress: pulumi.decodeOptional(map['logProgress'], pulumi.decodeBool),
      logVerbose: pulumi.decodeOptional(map['logVerbose'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runbookType: pulumi.decodeOptional(
        map['runbookType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
