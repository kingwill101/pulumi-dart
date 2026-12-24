// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointS3Setting({
  required final pulumi.Input<bool> addColumnName,
  required final pulumi.Input<String> bucketFolder,
  required final pulumi.Input<String> bucketName,
  required final pulumi.Input<String> cannedAclForObjects,
  required final pulumi.Input<bool> cdcInsertsAndUpdates,
  required final pulumi.Input<bool> cdcInsertsOnly,
  required final pulumi.Input<int> cdcMaxBatchInterval,
  required final pulumi.Input<int> cdcMinFileSize,
  required final pulumi.Input<String> cdcPath,
  required final pulumi.Input<String> compressionType,
  required final pulumi.Input<String> csvDelimiter,
  required final pulumi.Input<String> csvNoSupValue,
  required final pulumi.Input<String> csvNullValue,
  required final pulumi.Input<String> csvRowDelimiter,
  required final pulumi.Input<String> dataFormat,
  required final pulumi.Input<int> dataPageSize,
  required final pulumi.Input<String> datePartitionDelimiter,
  required final pulumi.Input<bool> datePartitionEnabled,
  required final pulumi.Input<String> datePartitionSequence,
  required final pulumi.Input<int> dictPageSizeLimit,
  required final pulumi.Input<bool> enableStatistics,
  required final pulumi.Input<String> encodingType,
  required final pulumi.Input<String> encryptionMode,
  required final pulumi.Input<String> externalTableDefinition,
  required final pulumi.Input<bool> glueCatalogGeneration,
  required final pulumi.Input<int> ignoreHeaderRows,
  required final pulumi.Input<int> ignoreHeadersRow,
  required final pulumi.Input<bool> includeOpForFullLoad,
  required final pulumi.Input<int> maxFileSize,
  required final pulumi.Input<bool> parquetTimestampInMillisecond,
  required final pulumi.Input<String> parquetVersion,
  required final pulumi.Input<bool> preserveTransactions,
  required final pulumi.Input<bool> rfc4180,
  required final pulumi.Input<int> rowGroupLength,
  required final pulumi.Input<String> serverSideEncryptionKmsKeyId,
  required final pulumi.Input<String> serviceAccessRoleArn,
  required final pulumi.Input<String> timestampColumnName,
  required final pulumi.Input<bool> useCsvNoSupValue,
  required final pulumi.Input<bool> useTaskStartTimeForFullLoadTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addColumnName': addColumnName,
      'bucketFolder': bucketFolder,
      'bucketName': bucketName,
      'cannedAclForObjects': cannedAclForObjects,
      'cdcInsertsAndUpdates': cdcInsertsAndUpdates,
      'cdcInsertsOnly': cdcInsertsOnly,
      'cdcMaxBatchInterval': cdcMaxBatchInterval,
      'cdcMinFileSize': cdcMinFileSize,
      'cdcPath': cdcPath,
      'compressionType': compressionType,
      'csvDelimiter': csvDelimiter,
      'csvNoSupValue': csvNoSupValue,
      'csvNullValue': csvNullValue,
      'csvRowDelimiter': csvRowDelimiter,
      'dataFormat': dataFormat,
      'dataPageSize': dataPageSize,
      'datePartitionDelimiter': datePartitionDelimiter,
      'datePartitionEnabled': datePartitionEnabled,
      'datePartitionSequence': datePartitionSequence,
      'dictPageSizeLimit': dictPageSizeLimit,
      'enableStatistics': enableStatistics,
      'encodingType': encodingType,
      'encryptionMode': encryptionMode,
      'externalTableDefinition': externalTableDefinition,
      'glueCatalogGeneration': glueCatalogGeneration,
      'ignoreHeaderRows': ignoreHeaderRows,
      'ignoreHeadersRow': ignoreHeadersRow,
      'includeOpForFullLoad': includeOpForFullLoad,
      'maxFileSize': maxFileSize,
      'parquetTimestampInMillisecond': parquetTimestampInMillisecond,
      'parquetVersion': parquetVersion,
      'preserveTransactions': preserveTransactions,
      'rfc4180': rfc4180,
      'rowGroupLength': rowGroupLength,
      'serverSideEncryptionKmsKeyId': serverSideEncryptionKmsKeyId,
      'serviceAccessRoleArn': serviceAccessRoleArn,
      'timestampColumnName': timestampColumnName,
      'useCsvNoSupValue': useCsvNoSupValue,
      'useTaskStartTimeForFullLoadTimestamp':
          useTaskStartTimeForFullLoadTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addColumnName: pulumi.decodeInput(
        map['addColumnName'],
        pulumi.decodeBool,
      ),
      bucketFolder: pulumi.decodeInput(
        map['bucketFolder'],
        pulumi.decodeString,
      ),
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      cannedAclForObjects: pulumi.decodeInput(
        map['cannedAclForObjects'],
        pulumi.decodeString,
      ),
      cdcInsertsAndUpdates: pulumi.decodeInput(
        map['cdcInsertsAndUpdates'],
        pulumi.decodeBool,
      ),
      cdcInsertsOnly: pulumi.decodeInput(
        map['cdcInsertsOnly'],
        pulumi.decodeBool,
      ),
      cdcMaxBatchInterval: pulumi.decodeInput(
        map['cdcMaxBatchInterval'],
        pulumi.decodeInt,
      ),
      cdcMinFileSize: pulumi.decodeInput(
        map['cdcMinFileSize'],
        pulumi.decodeInt,
      ),
      cdcPath: pulumi.decodeInput(map['cdcPath'], pulumi.decodeString),
      compressionType: pulumi.decodeInput(
        map['compressionType'],
        pulumi.decodeString,
      ),
      csvDelimiter: pulumi.decodeInput(
        map['csvDelimiter'],
        pulumi.decodeString,
      ),
      csvNoSupValue: pulumi.decodeInput(
        map['csvNoSupValue'],
        pulumi.decodeString,
      ),
      csvNullValue: pulumi.decodeInput(
        map['csvNullValue'],
        pulumi.decodeString,
      ),
      csvRowDelimiter: pulumi.decodeInput(
        map['csvRowDelimiter'],
        pulumi.decodeString,
      ),
      dataFormat: pulumi.decodeInput(map['dataFormat'], pulumi.decodeString),
      dataPageSize: pulumi.decodeInput(map['dataPageSize'], pulumi.decodeInt),
      datePartitionDelimiter: pulumi.decodeInput(
        map['datePartitionDelimiter'],
        pulumi.decodeString,
      ),
      datePartitionEnabled: pulumi.decodeInput(
        map['datePartitionEnabled'],
        pulumi.decodeBool,
      ),
      datePartitionSequence: pulumi.decodeInput(
        map['datePartitionSequence'],
        pulumi.decodeString,
      ),
      dictPageSizeLimit: pulumi.decodeInput(
        map['dictPageSizeLimit'],
        pulumi.decodeInt,
      ),
      enableStatistics: pulumi.decodeInput(
        map['enableStatistics'],
        pulumi.decodeBool,
      ),
      encodingType: pulumi.decodeInput(
        map['encodingType'],
        pulumi.decodeString,
      ),
      encryptionMode: pulumi.decodeInput(
        map['encryptionMode'],
        pulumi.decodeString,
      ),
      externalTableDefinition: pulumi.decodeInput(
        map['externalTableDefinition'],
        pulumi.decodeString,
      ),
      glueCatalogGeneration: pulumi.decodeInput(
        map['glueCatalogGeneration'],
        pulumi.decodeBool,
      ),
      ignoreHeaderRows: pulumi.decodeInput(
        map['ignoreHeaderRows'],
        pulumi.decodeInt,
      ),
      ignoreHeadersRow: pulumi.decodeInput(
        map['ignoreHeadersRow'],
        pulumi.decodeInt,
      ),
      includeOpForFullLoad: pulumi.decodeInput(
        map['includeOpForFullLoad'],
        pulumi.decodeBool,
      ),
      maxFileSize: pulumi.decodeInput(map['maxFileSize'], pulumi.decodeInt),
      parquetTimestampInMillisecond: pulumi.decodeInput(
        map['parquetTimestampInMillisecond'],
        pulumi.decodeBool,
      ),
      parquetVersion: pulumi.decodeInput(
        map['parquetVersion'],
        pulumi.decodeString,
      ),
      preserveTransactions: pulumi.decodeInput(
        map['preserveTransactions'],
        pulumi.decodeBool,
      ),
      rfc4180: pulumi.decodeInput(map['rfc4180'], pulumi.decodeBool),
      rowGroupLength: pulumi.decodeInput(
        map['rowGroupLength'],
        pulumi.decodeInt,
      ),
      serverSideEncryptionKmsKeyId: pulumi.decodeInput(
        map['serverSideEncryptionKmsKeyId'],
        pulumi.decodeString,
      ),
      serviceAccessRoleArn: pulumi.decodeInput(
        map['serviceAccessRoleArn'],
        pulumi.decodeString,
      ),
      timestampColumnName: pulumi.decodeInput(
        map['timestampColumnName'],
        pulumi.decodeString,
      ),
      useCsvNoSupValue: pulumi.decodeInput(
        map['useCsvNoSupValue'],
        pulumi.decodeBool,
      ),
      useTaskStartTimeForFullLoadTimestamp: pulumi.decodeInput(
        map['useTaskStartTimeForFullLoadTimestamp'],
        pulumi.decodeBool,
      ),
    );
  }
}
