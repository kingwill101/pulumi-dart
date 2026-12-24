// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_db_collection_progress_response.dart';
import 'mongo_db_error_response.dart';

/// Describes the progress of a database
class const MongoDbDatabaseProgressResponse({
  /// The number of document bytes copied during the Copying stage
  required final pulumi.Input<double> bytesCopied,

  /// The progress of the collections in the database. The keys are the unqualified names of the collections
  final pulumi.Input<Map<String, MongoDbCollectionProgressResponse>?>?
  collections,

  /// The number of documents copied during the Copying stage
  required final pulumi.Input<double> documentsCopied,

  /// The elapsed time in the format [ddd.]hh:mm:ss[.fffffff] (i.e. TimeSpan format)
  required final pulumi.Input<String> elapsedTime,

  /// The errors and warnings that have occurred for the current object. The keys are the error codes.
  required final pulumi.Input<Map<String, MongoDbErrorResponse>> errors,

  /// The number of oplog events awaiting replay
  required final pulumi.Input<double> eventsPending,

  /// The number of oplog events replayed so far
  required final pulumi.Input<double> eventsReplayed,

  /// The timestamp of the last oplog event received, or null if no oplog event has been received yet
  final pulumi.Input<String?>? lastEventTime,

  /// The timestamp of the last oplog event replayed, or null if no oplog event has been replayed yet
  final pulumi.Input<String?>? lastReplayTime,

  /// The name of the progress object. For a collection, this is the unqualified collection name. For a database, this is the database name. For the overall migration, this is null.
  final pulumi.Input<String?>? name,

  /// The qualified name of the progress object. For a collection, this is the database-qualified name. For a database, this is the database name. For the overall migration, this is null.
  final pulumi.Input<String?>? qualifiedName,

  /// The type of progress object
  /// Expected value is 'Database'.
  required final pulumi.Input<String> resultType,
  required final pulumi.Input<String> state,

  /// The total number of document bytes on the source at the beginning of the Copying stage, or -1 if the total size was unknown
  required final pulumi.Input<double> totalBytes,

  /// The total number of documents on the source at the beginning of the Copying stage, or -1 if the total count was unknown
  required final pulumi.Input<double> totalDocuments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bytesCopied': bytesCopied,
      'collections':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, MongoDbCollectionProgressResponse>,
            Map<String, Map<String, dynamic>>
          >(
            collections,
            (value) =>
                pulumi.Input.encodeMapValues<
                  MongoDbCollectionProgressResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'documentsCopied': documentsCopied,
      'elapsedTime': elapsedTime,
      'errors':
          pulumi.Input.mapInputValue<
            Map<String, MongoDbErrorResponse>,
            Map<String, Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeMapValues<
                  MongoDbErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'eventsPending': eventsPending,
      'eventsReplayed': eventsReplayed,
      'lastEventTime': ?lastEventTime,
      'lastReplayTime': ?lastReplayTime,
      'name': ?name,
      'qualifiedName': ?qualifiedName,
      'resultType': resultType,
      'state': state,
      'totalBytes': totalBytes,
      'totalDocuments': totalDocuments,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bytesCopied: pulumi.decodeInput(map['bytesCopied'], pulumi.decodeNumber),
      collections: pulumi.decodeOptionalInput(
        map['collections'],
        (value) => pulumi.decodeObjectMap(
          value,
          MongoDbCollectionProgressResponse.fromMap,
        ),
      ),
      documentsCopied: pulumi.decodeInput(
        map['documentsCopied'],
        pulumi.decodeNumber,
      ),
      elapsedTime: pulumi.decodeInput(map['elapsedTime'], pulumi.decodeString),
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectMap(value, MongoDbErrorResponse.fromMap),
      ),
      eventsPending: pulumi.decodeInput(
        map['eventsPending'],
        pulumi.decodeNumber,
      ),
      eventsReplayed: pulumi.decodeInput(
        map['eventsReplayed'],
        pulumi.decodeNumber,
      ),
      lastEventTime: pulumi.decodeOptionalInput(
        map['lastEventTime'],
        pulumi.decodeString,
      ),
      lastReplayTime: pulumi.decodeOptionalInput(
        map['lastReplayTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      qualifiedName: pulumi.decodeOptionalInput(
        map['qualifiedName'],
        pulumi.decodeString,
      ),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      totalBytes: pulumi.decodeInput(map['totalBytes'], pulumi.decodeNumber),
      totalDocuments: pulumi.decodeInput(
        map['totalDocuments'],
        pulumi.decodeNumber,
      ),
    );
  }
}
