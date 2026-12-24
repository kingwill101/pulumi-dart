// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'watchlist_entity_count.dart';
import 'watchlist_entity_population_mechanism.dart';
import 'watchlist_watchlist_user_preferences.dart';

/// Input properties used for looking up and filtering Watchlist resources.
class const WatchlistState({
  /// Output only. Time the watchlist was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. Description of the watchlist.
  final pulumi.Input<String?>? description,

  /// Required. Display name of the watchlist.
  /// Note that it must be at least one character and less than 63 characters
  /// (https://google.aip.dev/148).
  final pulumi.Input<String?>? displayName,

  /// Count of different types of entities in the watchlist.
  /// Structure is documented below.
  final pulumi.Input<List<WatchlistEntityCount>?>? entityCounts,

  /// Mechanism to populate entities in the watchlist.
  /// Structure is documented below.
  final pulumi.Input<WatchlistEntityPopulationMechanism?>?
  entityPopulationMechanism,

  /// The unique identifier for the Chronicle instance, which is the same as the customer ID.
  final pulumi.Input<String?>? instance,

  /// The location of the resource. This is the geographical region where the Chronicle instance resides, such as "us" or "europe-west2".
  final pulumi.Input<String?>? location,

  /// Optional. Weight applied to the risk score for entities
  /// in this watchlist.
  /// The default is 1.0 if it is not specified.
  final pulumi.Input<double?>? multiplyingFactor,

  /// Identifier. Resource name of the watchlist. This unique identifier is generated using values provided for the URL parameters.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/watchlists/{watchlist}
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Output only. Time the watchlist was last updated.
  final pulumi.Input<String?>? updateTime,

  /// Optional. The ID to use for the watchlist,
  /// which will become the final component of the watchlist's resource name.
  /// This value should be 4-63 characters, and valid characters
  /// are /a-z-/.
  final pulumi.Input<String?>? watchlistId,

  /// A collection of user preferences for watchlist UI configuration.
  /// Structure is documented below.
  final pulumi.Input<WatchlistWatchlistUserPreferences?>?
  watchlistUserPreferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'entityCounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<WatchlistEntityCount>,
            List<Map<String, dynamic>>
          >(
            entityCounts,
            (value) =>
                pulumi.Input.encodeList<
                  WatchlistEntityCount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'entityPopulationMechanism':
          ?pulumi.Input.mapOptionalInputValue<
            WatchlistEntityPopulationMechanism,
            Map<String, dynamic>
          >(entityPopulationMechanism, (value) => value.toMap()),
      'instance': ?instance,
      'location': ?location,
      'multiplyingFactor': ?multiplyingFactor,
      'name': ?name,
      'project': ?project,
      'updateTime': ?updateTime,
      'watchlistId': ?watchlistId,
      'watchlistUserPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            WatchlistWatchlistUserPreferences,
            Map<String, dynamic>
          >(watchlistUserPreferences, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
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
      entityCounts: pulumi.decodeOptionalInput(
        map['entityCounts'],
        (value) => pulumi.decodeObjectList(value, WatchlistEntityCount.fromMap),
      ),
      entityPopulationMechanism: pulumi.decodeOptionalObjectInput(
        map['entityPopulationMechanism'],
        WatchlistEntityPopulationMechanism.fromMap,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      multiplyingFactor: pulumi.decodeOptionalInput(
        map['multiplyingFactor'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      watchlistId: pulumi.decodeOptionalInput(
        map['watchlistId'],
        pulumi.decodeString,
      ),
      watchlistUserPreferences: pulumi.decodeOptionalObjectInput(
        map['watchlistUserPreferences'],
        WatchlistWatchlistUserPreferences.fromMap,
      ),
    );
  }
}
