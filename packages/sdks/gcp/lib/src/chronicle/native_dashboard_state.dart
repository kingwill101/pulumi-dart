// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'native_dashboard_chart.dart';
import 'native_dashboard_filter.dart';

/// Input properties used for looking up and filtering NativeDashboard resources.
class const NativeDashboardState({
  /// The access level of the dashboard.
  /// Possible values:
  /// DASHBOARD_PRIVATE
  /// DASHBOARD_PUBLIC
  final pulumi.Input<String?>? access,

  /// A list of charts included in the dashboard definition.
  /// Structure is documented below.
  final pulumi.Input<List<NativeDashboardChart>?>? charts,

  /// The creation time of the dashboard.
  final pulumi.Input<String?>? createTime,

  /// The ID of the user who created the dashboard.
  final pulumi.Input<String?>? createUserId,

  /// The unique ID of the Dashboard.
  final pulumi.Input<String?>? dashboardId,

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
  final pulumi.Input<String?>? displayName,

  /// Server-computed checksum for optimistic concurrency control,
  /// sent on update and delete requests.
  final pulumi.Input<String?>? etag,

  /// Global filters defined for the dashboard.
  /// Structure is documented below.
  final pulumi.Input<List<NativeDashboardFilter>?>? filters,

  /// (Output)
  /// The server-generated fingerprint of the dashboard definition.
  final pulumi.Input<String?>? fingerprint,

  /// The ID of the Chronicle instance.
  final pulumi.Input<String?>? instance,

  /// Whether the dashboard is pinned by the user.
  final pulumi.Input<bool?>? isPinned,

  /// (Output)
  /// The time when this dashboard was last viewed.
  final pulumi.Input<String?>? lastViewedTime,

  /// The location of the Chronicle instance.
  final pulumi.Input<String?>? location,

  /// The full resource name of the dashboard.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The type of dashboard.
  /// Possible values:
  /// CURATED, PRIVATE, PUBLIC, CUSTOM, MARKETPLACE
  final pulumi.Input<String?>? type,

  /// The time when the dashboard was last edited.
  final pulumi.Input<String?>? updateTime,

  /// The ID of the user who last edited the dashboard.
  final pulumi.Input<String?>? updateUserId,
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
      'createTime': ?createTime,
      'createUserId': ?createUserId,
      'dashboardId': ?dashboardId,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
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
      'fingerprint': ?fingerprint,
      'instance': ?instance,
      'isPinned': ?isPinned,
      'lastViewedTime': ?lastViewedTime,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'type': ?type,
      'updateTime': ?updateTime,
      'updateUserId': ?updateUserId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeOptionalInput(map['access'], pulumi.decodeString),
      charts: pulumi.decodeOptionalInput(
        map['charts'],
        (value) => pulumi.decodeObjectList(value, NativeDashboardChart.fromMap),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      createUserId: pulumi.decodeOptionalInput(
        map['createUserId'],
        pulumi.decodeString,
      ),
      dashboardId: pulumi.decodeOptionalInput(
        map['dashboardId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, NativeDashboardFilter.fromMap),
      ),
      fingerprint: pulumi.decodeOptionalInput(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      isPinned: pulumi.decodeOptionalInput(map['isPinned'], pulumi.decodeBool),
      lastViewedTime: pulumi.decodeOptionalInput(
        map['lastViewedTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      updateUserId: pulumi.decodeOptionalInput(
        map['updateUserId'],
        pulumi.decodeString,
      ),
    );
  }
}
