import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/dynamodb.dart' as aws_dynamodb;
import 'package:pulumi_gcp/firestore.dart' as firestore;
import 'package:pulumi_gcp/projects.dart' as gcp_projects;

/// A document in the provider-neutral cookbook data model.
class SeedDocument {
  const SeedDocument({
    required this.collection,
    required this.id,
    required this.fields,
  });

  final String collection;
  final String id;
  final Map<String, Object?> fields;
}

/// Shared contract for the seeded-data cookbook recipe.
abstract interface class DocumentStore {
  pulumi.Output<String> get name;
  void put(SeedDocument document);
}

class GcpDocumentStore extends pulumi.ComponentResource
    implements DocumentStore {
  late final firestore.Database resource;
  @override
  late final pulumi.Output<String> name;

  GcpDocumentStore(
    String name, {
    required pulumi.Input<String> project,
    required pulumi.Input<String> location,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'cookbook:gcp:DocumentStore',
         name,
         const {},
         options ?? pulumi.ComponentResourceOptions(),
       ) {
    final api = gcp_projects.Service(
      '$name-api',
      args: gcp_projects.ServiceArgs(
        project: project,
        service: 'firestore.googleapis.com'.output(),
        disableOnDestroy: false.output(),
      ),
      options: pulumi.CustomResourceOptions(parent: this),
    );
    resource = firestore.Database(
      '$name-database',
      args: firestore.DatabaseArgs(
        locationId: location,
        name: '(default)'.output(),
        project: project,
        type: 'FIRESTORE_NATIVE'.output(),
        deleteProtectionState: 'DELETE_PROTECTION_DISABLED'.output(),
        deletionPolicy: 'DELETE'.output(),
      ),
      options: pulumi.CustomResourceOptions(parent: this, dependsOn: [api]),
    );
    this.name = resource.name;
    registerOutputs({'name': this.name});
  }

  @override
  void put(SeedDocument document) {
    firestore.Document(
      '${document.collection}-${document.id}',
      args: firestore.DocumentArgs(
        collection: document.collection.output(),
        database: resource.name,
        documentId: document.id.output(),
        fields: jsonEncode(_firestoreFields(document.fields)).output(),
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [resource],
      ),
    );
  }

  void addCompositeIndex({
    required String collection,
    required String firstField,
    required String secondField,
  }) {
    firestore.Index(
      '$collection-index',
      args: firestore.IndexArgs(
        collection: collection.output(),
        database: resource.name,
        queryScope: 'COLLECTION'.output(),
        fields: [
          firestore.IndexField(
            fieldPath: firstField.output(),
            order: 'ASCENDING'.output(),
          ),
          firestore.IndexField(
            fieldPath: secondField.output(),
            order: 'ASCENDING'.output(),
          ),
        ].output(),
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [resource],
      ),
    );
  }

  void addDailyBackup({required String retention}) {
    firestore.BackupSchedule(
      'daily-backup',
      args: firestore.BackupScheduleArgs(
        database: resource.name,
        retention: retention.output(),
        dailyRecurrence: <String, dynamic>{}.output(),
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [resource],
      ),
    );
  }
}

class AwsDocumentStore extends pulumi.ComponentResource
    implements DocumentStore {
  late final aws_dynamodb.Table resource;
  @override
  late final pulumi.Output<String> name;

  AwsDocumentStore(
    String name, {
    pulumi.Input<String>? tableName,
    pulumi.Input<String>? region,
    pulumi.Input<Map<String, String>>? tags,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'cookbook:aws:DocumentStore',
         name,
         const {},
         options ?? pulumi.ComponentResourceOptions(),
       ) {
    resource = aws_dynamodb.Table(
      '$name-table',
      args: aws_dynamodb.TableArgs(
        name: tableName ?? '$name-documents'.output(),
        region: region,
        billingMode: 'PAY_PER_REQUEST'.output(),
        hashKey: 'document_id'.output(),
        attributes: [
          aws_dynamodb.TableAttribute(
            name: 'document_id'.output(),
            type: 'S'.output(),
          ),
        ].output(),
        pointInTimeRecovery: aws_dynamodb.TablePointInTimeRecovery(
          enabled: true.output(),
        ).output(),
        tags: tags,
      ),
      options: pulumi.CustomResourceOptions(parent: this),
    );
    this.name = resource.name;
    registerOutputs({'name': this.name});
  }

  @override
  void put(SeedDocument document) {
    final key = '${document.collection}/${document.id}';
    final item = <String, dynamic>{
      'document_id': {'S': key},
      'collection': {'S': document.collection},
      'data': {'M': _dynamoMap(document.fields)},
    };
    aws_dynamodb.TableItem(
      '${document.collection}-${document.id}',
      args: aws_dynamodb.TableItemArgs(
        tableName: resource.name,
        hashKey: 'document_id'.output(),
        item: jsonEncode(item).output(),
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [resource],
      ),
    );
  }
}

Map<String, dynamic> _firestoreFields(Map<String, Object?> fields) {
  return fields.map((key, value) => MapEntry(key, _firestoreValue(value)));
}

Map<String, dynamic> _firestoreValue(Object? value) {
  return switch (value) {
    null => {'nullValue': null},
    bool value => {'booleanValue': value},
    int value => {'integerValue': value},
    num value => {'doubleValue': value.toDouble()},
    String value => {'stringValue': value},
    DateTime value => {'timestampValue': value.toUtc().toIso8601String()},
    List<Object?> value => {
      'arrayValue': {'values': value.map(_firestoreValue).toList()},
    },
    Map<String, Object?> value => {
      'mapValue': {'fields': _firestoreFields(value)},
    },
    _ => throw ArgumentError('Unsupported Firestore value: $value'),
  };
}

Map<String, dynamic> _dynamoMap(Map<String, Object?> values) {
  return values.map((key, value) => MapEntry(key, _dynamoValue(value)));
}

Map<String, dynamic> _dynamoValue(Object? value) {
  return switch (value) {
    null => {'NULL': true},
    bool value => {'BOOL': value},
    num value => {'N': value.toString()},
    String value => {'S': value},
    List<Object?> value => {'L': value.map(_dynamoValue).toList()},
    Map<String, Object?> value => {'M': _dynamoMap(value)},
    _ => throw ArgumentError('Unsupported DynamoDB value: $value'),
  };
}
