import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_project_summary_response.dart';
import 'servers_project_summary_response.dart';

/// Class for migrate project properties.
class const MigrateProjectPropertiesResponse({
  /// Gets the last time the project summary was refreshed.
  required final pulumi.Input<String> lastSummaryRefreshedTime,

  /// Provisioning state of the migrate project.
  final pulumi.Input<String?>? provisioningState,

  /// Gets the refresh summary state.
  required final pulumi.Input<String> refreshSummaryState,

  /// Gets or sets the list of tools registered with the migrate project.
  final pulumi.Input<List<String>?>? registeredTools,

  /// Gets the summary of the migrate project.
  required final pulumi.Input<Map<String, dynamic>> summary,
}) {
  /// Typed view of [summary].
  pulumi.Output<Map<String, MigrateProjectPropertiesResponseSummaryUnion>>
  get summaryValue => summary
      .toOutput()
      .apply<Map<String, MigrateProjectPropertiesResponseSummaryUnion>>(
        (items) =>
            pulumi.decodeMap<MigrateProjectPropertiesResponseSummaryUnion>(
              items,
              MigrateProjectPropertiesResponseSummaryUnion.fromValue,
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastSummaryRefreshedTime': lastSummaryRefreshedTime,
      'provisioningState': ?provisioningState,
      'refreshSummaryState': refreshSummaryState,
      'registeredTools': ?registeredTools,
      'summary': summary,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastSummaryRefreshedTime: pulumi.decodeInput(
        map['lastSummaryRefreshedTime'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      refreshSummaryState: pulumi.decodeInput(
        map['refreshSummaryState'],
        pulumi.decodeString,
      ),
      registeredTools: pulumi.decodeOptionalInput(
        map['registeredTools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      summary: pulumi.decodeInput(
        map['summary'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class MigrateProjectPropertiesResponseSummaryUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateProjectPropertiesResponseSummaryUnion item => item,
    DatabaseProjectSummaryResponse item =>
      MigrateProjectPropertiesResponseSummaryUnionAsDatabaseProjectSummaryResponse(
        item,
      ),
    ServersProjectSummaryResponse item =>
      MigrateProjectPropertiesResponseSummaryUnionAsServersProjectSummaryResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateProjectPropertiesResponseSummaryUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateProjectPropertiesResponseSummaryUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'Databases' =>
      MigrateProjectPropertiesResponseSummaryUnionAsDatabaseProjectSummaryResponse(
        DatabaseProjectSummaryResponse.fromMap(map),
      ),
    'Servers' =>
      MigrateProjectPropertiesResponseSummaryUnionAsServersProjectSummaryResponse(
        ServersProjectSummaryResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateProjectPropertiesResponseSummaryUnion discriminator',
    ),
  };
}

final class const MigrateProjectPropertiesResponseSummaryUnionAsDatabaseProjectSummaryResponse(
  final DatabaseProjectSummaryResponse value,
) extends MigrateProjectPropertiesResponseSummaryUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'Databases',
    ...value.toMap(),
  };
}

final class const MigrateProjectPropertiesResponseSummaryUnionAsServersProjectSummaryResponse(
  final ServersProjectSummaryResponse value,
) extends MigrateProjectPropertiesResponseSummaryUnion {
  @override
  Map<String, dynamic> toMap() => {'instanceType': 'Servers', ...value.toMap()};
}
