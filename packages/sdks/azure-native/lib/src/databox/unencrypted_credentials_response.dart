import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_disk_job_secrets_response.dart';
import 'data_box_disk_job_secrets_response.dart';
import 'data_box_heavy_job_secrets_response.dart';
import 'databox_job_secrets_response.dart';

/// Unencrypted credentials for accessing device.
class const UnencryptedCredentialsResponse({
  /// Name of the job.
  required final pulumi.Input<String> jobName,

  /// Secrets related to this job.
  required final pulumi.Input<dynamic> jobSecrets,
}) {
  /// Typed view of [jobSecrets].
  pulumi.Output<UnencryptedCredentialsResponseJobSecretsUnion>
  get jobSecretsValue =>
      pulumi.decodeUnionInput<UnencryptedCredentialsResponseJobSecretsUnion>(
        jobSecrets,
        UnencryptedCredentialsResponseJobSecretsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jobName': jobName, 'jobSecrets': jobSecrets};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      jobSecrets: pulumi.decodeInput(map['jobSecrets'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'jobSecretsType' wire property.
sealed class UnencryptedCredentialsResponseJobSecretsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    UnencryptedCredentialsResponseJobSecretsUnion item => item,
    DataboxJobSecretsResponse item =>
      UnencryptedCredentialsResponseJobSecretsUnionAsDataboxJobSecretsResponse(
        item,
      ),
    CustomerDiskJobSecretsResponse item =>
      UnencryptedCredentialsResponseJobSecretsUnionAsCustomerDiskJobSecretsResponse(
        item,
      ),
    DataBoxDiskJobSecretsResponse item =>
      UnencryptedCredentialsResponseJobSecretsUnionAsDataBoxDiskJobSecretsResponse(
        item,
      ),
    DataBoxHeavyJobSecretsResponse item =>
      UnencryptedCredentialsResponseJobSecretsUnionAsDataBoxHeavyJobSecretsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      UnencryptedCredentialsResponseJobSecretsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid UnencryptedCredentialsResponseJobSecretsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobSecretsType']) {
    'DataBox' =>
      UnencryptedCredentialsResponseJobSecretsUnionAsDataboxJobSecretsResponse(
        DataboxJobSecretsResponse.fromMap(map),
      ),
    'DataBoxCustomerDisk' =>
      UnencryptedCredentialsResponseJobSecretsUnionAsCustomerDiskJobSecretsResponse(
        CustomerDiskJobSecretsResponse.fromMap(map),
      ),
    'DataBoxDisk' =>
      UnencryptedCredentialsResponseJobSecretsUnionAsDataBoxDiskJobSecretsResponse(
        DataBoxDiskJobSecretsResponse.fromMap(map),
      ),
    'DataBoxHeavy' =>
      UnencryptedCredentialsResponseJobSecretsUnionAsDataBoxHeavyJobSecretsResponse(
        DataBoxHeavyJobSecretsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown UnencryptedCredentialsResponseJobSecretsUnion discriminator',
    ),
  };
}

final class const UnencryptedCredentialsResponseJobSecretsUnionAsDataboxJobSecretsResponse(
  final DataboxJobSecretsResponse value,
) extends UnencryptedCredentialsResponseJobSecretsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobSecretsType': 'DataBox',
    ...value.toMap(),
  };
}

final class const UnencryptedCredentialsResponseJobSecretsUnionAsCustomerDiskJobSecretsResponse(
  final CustomerDiskJobSecretsResponse value,
) extends UnencryptedCredentialsResponseJobSecretsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobSecretsType': 'DataBoxCustomerDisk',
    ...value.toMap(),
  };
}

final class const UnencryptedCredentialsResponseJobSecretsUnionAsDataBoxDiskJobSecretsResponse(
  final DataBoxDiskJobSecretsResponse value,
) extends UnencryptedCredentialsResponseJobSecretsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobSecretsType': 'DataBoxDisk',
    ...value.toMap(),
  };
}

final class const UnencryptedCredentialsResponseJobSecretsUnionAsDataBoxHeavyJobSecretsResponse(
  final DataBoxHeavyJobSecretsResponse value,
) extends UnencryptedCredentialsResponseJobSecretsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobSecretsType': 'DataBoxHeavy',
    ...value.toMap(),
  };
}
