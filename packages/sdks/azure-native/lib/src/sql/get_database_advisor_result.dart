// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recommended_action_response.dart';

/// Result data returned by getDatabaseAdvisor.
class const GetDatabaseAdvisorResult({
  /// Gets the status of availability of this advisor to customers. Possible values are 'GA', 'PublicPreview', 'LimitedPublicPreview' and 'PrivatePreview'.
  final String? advisorStatus,

  /// Gets the auto-execute status (whether to let the system execute the recommendations) of this advisor. Possible values are 'Enabled' and 'Disabled'
  final String? autoExecuteStatus,

  /// Gets the resource from which current value of auto-execute status is inherited. Auto-execute status can be set on (and inherited from) different levels in the resource hierarchy. Possible values are 'Subscription', 'Server', 'ElasticPool', 'Database' and 'Default' (when status is not explicitly set on any level).
  final String? autoExecuteStatusInheritedFrom,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource ID.
  final String? id,

  /// Resource kind.
  final String? kind,

  /// Gets the time when the current resource was analyzed for recommendations by this advisor.
  final String? lastChecked,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// Gets that status of recommendations for this advisor and reason for not having any recommendations. Possible values include, but are not limited to, 'Ok' (Recommendations available),LowActivity (not enough workload to analyze), 'DbSeemsTuned' (Database is doing well), etc.
  final String? recommendationsStatus,

  /// Gets the recommended actions for this advisor.
  final List<RecommendedActionResponse>? recommendedActions,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advisorStatus': ?advisorStatus,
      'autoExecuteStatus': ?autoExecuteStatus,
      'autoExecuteStatusInheritedFrom': ?autoExecuteStatusInheritedFrom,
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'kind': ?kind,
      'lastChecked': ?lastChecked,
      'location': ?location,
      'name': ?name,
      'recommendationsStatus': ?recommendationsStatus,
      'recommendedActions': ?switch (recommendedActions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RecommendedActionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advisorStatus: pulumi.decodeOptional(
        map['advisorStatus'],
        pulumi.decodeString,
      ),
      autoExecuteStatus: pulumi.decodeOptional(
        map['autoExecuteStatus'],
        pulumi.decodeString,
      ),
      autoExecuteStatusInheritedFrom: pulumi.decodeOptional(
        map['autoExecuteStatusInheritedFrom'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lastChecked: pulumi.decodeOptional(
        map['lastChecked'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      recommendationsStatus: pulumi.decodeOptional(
        map['recommendationsStatus'],
        pulumi.decodeString,
      ),
      recommendedActions: pulumi.decodeOptional(
        map['recommendedActions'],
        (value) =>
            pulumi.decodeObjectList(value, RecommendedActionResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
