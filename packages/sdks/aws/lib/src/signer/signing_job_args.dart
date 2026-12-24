// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'signing_job_destination.dart';
import 'signing_job_source.dart';

/// {@template pulumi_signer_signing_job_signing_job_args_doc}
/// The set of arguments for SigningJob.
/// {@endtemplate}
/// {@macro pulumi_signer_signing_job_signing_job_args_doc}
class const SigningJobArgs({
  /// The S3 bucket in which to save your signed object. See Destination below for details.
  required final pulumi.Input<SigningJobDestination> destination,

  /// Set this argument to `true` to ignore signing job failures and retrieve failed status and reason. Default `false`.
  final pulumi.Input<bool?>? ignoreSigningJobFailure,

  /// The name of the profile to initiate the signing operation.
  required final pulumi.Input<String> profileName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The S3 bucket that contains the object to sign. See Source below for details.
  required final pulumi.Input<SigningJobSource> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          pulumi.Input.mapInputValue<
            SigningJobDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'ignoreSigningJobFailure': ?ignoreSigningJobFailure,
      'profileName': profileName,
      'region': ?region,
      'source':
          pulumi.Input.mapInputValue<SigningJobSource, Map<String, dynamic>>(
            source,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeObjectInput(
        map['destination'],
        SigningJobDestination.fromMap,
      ),
      ignoreSigningJobFailure: pulumi.decodeOptionalInput(
        map['ignoreSigningJobFailure'],
        pulumi.decodeBool,
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      source: pulumi.decodeObjectInput(map['source'], SigningJobSource.fromMap),
    );
  }
}
