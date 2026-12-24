// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_subscription_bigtable_config_column_family_mapping.dart';

class const GetSubscriptionBigtableConfig({
  /// The app profile to use for the Bigtable writes. If not specified, the "default" application
  /// profile will be used. The app profile must use single-cluster routing.
  required final pulumi.Input<String> appProfileId,

  /// Configuration that allows writing row keys and/or columns based on fields in the input message.
  /// The input message format must be JSON if this field is set.
  ///
  /// If this field is set, top-level message fields are written to the 'data' column family with
  /// the field name as the column qualifier by default, or to an existing column family whose name
  /// matches the field name. The cell timestamp is the message publish time.
  ///
  /// If this field is not set, the row key is constructed from the subscription name, message ID hash,
  /// and message ID delimited by '#', and the message bytes are written to the 'data' column family
  /// with an empty-string column qualifier.
  required final pulumi.Input<
    List<GetSubscriptionBigtableConfigColumnFamilyMapping>
  >
  columnFamilyMappings,

  /// The service account to use to write to Bigtable. The subscription creator or updater that
  /// specifies this field must have 'iam.serviceAccounts.actAs' permission on the service account.
  /// If not specified, the Pub/Sub [service agent](https://cloud.google.com/iam/docs/service-agents),
  /// service-{project_number}@gcp-sa-pubsub.iam.gserviceaccount.com, is used.
  required final pulumi.Input<String> serviceAccountEmail,

  /// An output-only field that indicates whether or not the subscription can receive messages.
  required final pulumi.Input<String> state,

  /// The unique name of the table to write messages to, of the form
  /// 'projects/{project}/instances/{instance}/tables/{table}'.
  required final pulumi.Input<String> table,

  /// When true, write the subscription name, messageId, publishTime, attributes, and orderingKey to
  /// additional columns in the table under the 'pubsub_metadata' column family. The subscription name,
  /// messageId, and publishTime fields are put in their own columns while all other message properties
  /// (other than data) are written to a JSON object in the attributes column.
  required final pulumi.Input<bool> writeMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appProfileId': appProfileId,
      'columnFamilyMappings':
          pulumi.Input.mapInputValue<
            List<GetSubscriptionBigtableConfigColumnFamilyMapping>,
            List<Map<String, dynamic>>
          >(
            columnFamilyMappings,
            (value) =>
                pulumi.Input.encodeList<
                  GetSubscriptionBigtableConfigColumnFamilyMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccountEmail': serviceAccountEmail,
      'state': state,
      'table': table,
      'writeMetadata': writeMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appProfileId: pulumi.decodeInput(
        map['appProfileId'],
        pulumi.decodeString,
      ),
      columnFamilyMappings: pulumi.decodeInput(
        map['columnFamilyMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionBigtableConfigColumnFamilyMapping.fromMap,
        ),
      ),
      serviceAccountEmail: pulumi.decodeInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
      writeMetadata: pulumi.decodeInput(
        map['writeMetadata'],
        pulumi.decodeBool,
      ),
    );
  }
}
