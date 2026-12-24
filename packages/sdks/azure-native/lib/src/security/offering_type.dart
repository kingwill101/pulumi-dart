import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the security offering.
enum OfferingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cspmMonitorAws("CspmMonitorAws"),
  defenderForContainersAws("DefenderForContainersAws"),
  defenderForServersAws("DefenderForServersAws"),
  defenderForDatabasesAws("DefenderForDatabasesAws"),
  cspmMonitorGcp("CspmMonitorGcp"),
  cspmMonitorGithub("CspmMonitorGithub"),
  cspmMonitorAzureDevOps("CspmMonitorAzureDevOps"),
  defenderForServersGcp("DefenderForServersGcp"),
  defenderForContainersGcp("DefenderForContainersGcp"),
  defenderForDatabasesGcp("DefenderForDatabasesGcp"),
  defenderCspmAws("DefenderCspmAws"),
  defenderCspmGcp("DefenderCspmGcp"),
  cspmMonitorGitLab("CspmMonitorGitLab"),
  cspmMonitorDockerHub("CspmMonitorDockerHub"),
  defenderForContainersDockerHub("DefenderForContainersDockerHub"),
  defenderCspmDockerHub("DefenderCspmDockerHub"),
  cspmMonitorJFrog("CspmMonitorJFrog"),
  defenderForContainersJFrog("DefenderForContainersJFrog"),
  defenderCspmJFrog("DefenderCspmJFrog");

  static OfferingType fromValue(String value) => switch (value) {
    "CspmMonitorAws" => .cspmMonitorAws,
    "DefenderForContainersAws" => .defenderForContainersAws,
    "DefenderForServersAws" => .defenderForServersAws,
    "DefenderForDatabasesAws" => .defenderForDatabasesAws,
    "CspmMonitorGcp" => .cspmMonitorGcp,
    "CspmMonitorGithub" => .cspmMonitorGithub,
    "CspmMonitorAzureDevOps" => .cspmMonitorAzureDevOps,
    "DefenderForServersGcp" => .defenderForServersGcp,
    "DefenderForContainersGcp" => .defenderForContainersGcp,
    "DefenderForDatabasesGcp" => .defenderForDatabasesGcp,
    "DefenderCspmAws" => .defenderCspmAws,
    "DefenderCspmGcp" => .defenderCspmGcp,
    "CspmMonitorGitLab" => .cspmMonitorGitLab,
    "CspmMonitorDockerHub" => .cspmMonitorDockerHub,
    "DefenderForContainersDockerHub" => .defenderForContainersDockerHub,
    "DefenderCspmDockerHub" => .defenderCspmDockerHub,
    "CspmMonitorJFrog" => .cspmMonitorJFrog,
    "DefenderForContainersJFrog" => .defenderForContainersJFrog,
    "DefenderCspmJFrog" => .defenderCspmJFrog,
    _ => throw ArgumentError('Unknown OfferingType value: $value'),
  };
}
