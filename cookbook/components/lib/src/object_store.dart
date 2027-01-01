import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/s3.dart' as aws_s3;
import 'package:pulumi_gcp/storage.dart' as gcp_storage;

/// The object-storage contract shared by the cookbook's backend recipes.
///
/// The contract intentionally exposes stable application values while each
/// implementation still owns its native provider resources and settings.
abstract interface class ObjectStore {
  pulumi.Output<String> get name;
  pulumi.Output<String> get uri;
}

class GcpObjectStore extends pulumi.ComponentResource implements ObjectStore {
  late final gcp_storage.Bucket resource;
  @override
  late final pulumi.Output<String> name;
  @override
  late final pulumi.Output<String> uri;

  GcpObjectStore(
    String name, {
    required pulumi.Input<String> project,
    required pulumi.Input<String> location,
    required pulumi.Input<String> bucketName,
    pulumi.Input<bool>? forceDestroy,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'cookbook:gcp:ObjectStore',
         name,
         const {},
         options ?? pulumi.ComponentResourceOptions(),
       ) {
    resource = gcp_storage.Bucket(
      '$name-bucket',
      args: gcp_storage.BucketArgs(
        project: project,
        name: bucketName,
        location: location,
        uniformBucketLevelAccess: true.output(),
        forceDestroy: forceDestroy ?? false.output(),
        versioning: gcp_storage.BucketVersioning(
          enabled: true.output(),
        ).output(),
      ),
      options: pulumi.CustomResourceOptions(parent: this),
    );
    this.name = resource.name;
    uri = resource.name.apply((value) => 'gs://$value');
    registerOutputs({'name': this.name, 'uri': uri});
  }
}

class AwsObjectStore extends pulumi.ComponentResource implements ObjectStore {
  late final aws_s3.Bucket resource;
  @override
  late final pulumi.Output<String> name;
  @override
  late final pulumi.Output<String> uri;

  AwsObjectStore(
    String name, {
    required pulumi.Input<String> bucketName,
    pulumi.Input<String>? region,
    pulumi.Input<bool>? forceDestroy,
    pulumi.Input<Map<String, String>>? tags,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'cookbook:aws:ObjectStore',
         name,
         const {},
         options ?? pulumi.ComponentResourceOptions(),
       ) {
    resource = aws_s3.Bucket(
      '$name-bucket',
      args: aws_s3.BucketArgs(
        bucket: bucketName,
        region: region,
        forceDestroy: forceDestroy ?? false.output(),
        tags: tags,
      ),
      options: pulumi.CustomResourceOptions(parent: this),
    );
    aws_s3.BucketVersioningS3(
      '$name-versioning',
      args: aws_s3.BucketVersioningArgs(
        bucket: resource.id,
        region: region,
        versioningConfiguration: aws_s3.BucketVersioningVersioningConfiguration(
          status: 'Enabled'.output(),
        ).output(),
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [resource],
      ),
    );
    this.name = resource.bucket;
    uri = resource.bucket.apply((value) => 's3://$value');
    registerOutputs({'name': this.name, 'uri': uri});
  }
}
