// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'native_dashboard_chart.dart';
import 'native_dashboard_filter.dart';

/// {@template pulumi_chronicle_native_dashboard_native_dashboard_args_doc}
/// The set of arguments for NativeDashboard.
/// {@endtemplate}
/// {@macro pulumi_chronicle_native_dashboard_native_dashboard_args_doc}
class const NativeDashboardArgs({
  /// The access level of the dashboard.
  /// Possible values:
  /// DASHBOARD_PRIVATE
  /// DASHBOARD_PUBLIC
  final pulumi.Input<String?>? access,

  /// A list of charts included in the dashboard definition.
  /// Structure is documented below.
  final pulumi.Input<List<NativeDashboardChart>?>? charts,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A description of the dashboard.
  final pulumi.Input<String?>? description,

  /// The display name/title of the dashboard visible to users.
  required final pulumi.Input<String> displayName,

  /// Global filters defined for the dashboard.
  /// Structure is documented below.
  final pulumi.Input<List<NativeDashboardFilter>?>? filters,

  /// The ID of the Chronicle instance.
  required final pulumi.Input<String> instance,

  /// Whether the dashboard is pinned by the user.
  final pulumi.Input<bool?>? isPinned,

  /// The location of the Chronicle instance.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The type of dashboard.
  /// Possible values:
  /// CURATED, PRIVATE, PUBLIC, CUSTOM, MARKETPLACE
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': ?access,
      'charts':
          ?pulumi.Input.mapOptionalInputValue<
            List<NativeDashboardChart>,
            List<Map<String, dynamic>>
          >(
            charts,
            (value) =>
                pulumi.Input.encodeList<
                  NativeDashboardChart,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': displayName,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<NativeDashboardFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  NativeDashboardFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instance': instance,
      'isPinned': ?isPinned,
      'location': location,
      'project': ?project,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeOptionalInput(map['access'], pulumi.decodeString),
      charts: pulumi.decodeOptionalInput(
        map['charts'],
        (value) => pulumi.decodeObjectList(value, NativeDashboardChart.fromMap),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, NativeDashboardFilter.fromMap),
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      isPinned: pulumi.decodeOptionalInput(map['isPinned'], pulumi.decodeBool),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
