// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gce_setup_response.dart';
import 'upgrade_history_entry_response_notebooks_v2.dart';

/// Result data returned by getInstance.
class const GetInstanceNotebooksV2Result({
  /// Instance creation time.
  final String? createTime,

  /// Email address of entity that sent original CreateInstance request.
  final String? creator,

  /// Optional. If true, the notebook instance will not register with the proxy.
  final bool? disableProxyAccess,

  /// Optional. Compute Engine setup for the notebook. Uses notebook-defined fields.
  final GceSetupResponse? gceSetup,

  /// Additional information about instance health. Example: healthInfo": { "docker_proxy_agent_status": "1", "docker_status": "1", "jupyterlab_api_status": "-1", "jupyterlab_status": "-1", "updated": "2020-10-18 09:40:03.573409" }
  final Map<String, String>? healthInfo,

  /// Instance health_state.
  final String? healthState,

  /// Optional. Input only. The owner of this instance after creation. Format: `alias@example.com` Currently supports one owner only. If not specified, all of the service account users of your VM instance's service account can use the instance.
  final List<String>? instanceOwners,

  /// Optional. Labels to apply to this instance. These can be later modified by the UpdateInstance method.
  final Map<String, String>? labels,

  /// The name of this notebook instance. Format: `projects/{project_id}/locations/{location}/instances/{instance_id}`
  final String? name,

  /// The proxy endpoint that is used to access the Jupyter notebook.
  final String? proxyUri,

  /// The state of this instance.
  final String? state,

  /// Instance update time.
  final String? updateTime,

  /// The upgrade history of this instance.
  final List<UpgradeHistoryEntryResponseNotebooksV2>? upgradeHistory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'creator': ?creator,
      'disableProxyAccess': ?disableProxyAccess,
      'gceSetup': ?gceSetup?.toMap(),
      'healthInfo': ?healthInfo,
      'healthState': ?healthState,
      'instanceOwners': ?instanceOwners,
      'labels': ?labels,
      'name': ?name,
      'proxyUri': ?proxyUri,
      'state': ?state,
      'updateTime': ?updateTime,
      'upgradeHistory': ?switch (upgradeHistory) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            UpgradeHistoryEntryResponseNotebooksV2,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      creator: pulumi.decodeOptional(map['creator'], pulumi.decodeString),
      disableProxyAccess: pulumi.decodeOptional(
        map['disableProxyAccess'],
        pulumi.decodeBool,
      ),
      gceSetup: pulumi.decodeNullableObject(
        map['gceSetup'],
        GceSetupResponse.fromMap,
      ),
      healthInfo: pulumi.decodeOptional(
        map['healthInfo'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      healthState: pulumi.decodeOptional(
        map['healthState'],
        pulumi.decodeString,
      ),
      instanceOwners: pulumi.decodeOptional(
        map['instanceOwners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      proxyUri: pulumi.decodeOptional(map['proxyUri'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      upgradeHistory: pulumi.decodeOptional(
        map['upgradeHistory'],
        (value) => pulumi.decodeObjectList(
          value,
          UpgradeHistoryEntryResponseNotebooksV2.fromMap,
        ),
      ),
    );
  }
}
