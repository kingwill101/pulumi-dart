import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_copy_args.dart';
import 'object_copy_grant.dart';
import 'object_copy_override_provider.dart';
import 'object_copy_state.dart';

/// Provides a resource for copying an S3 object.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const test = new aws.s3.ObjectCopy("test", {
///     grants: [{
///         uri: "http://acs.amazonaws.com/groups/global/AllUsers",
///         type: "Group",
///         permissions: ["READ"],
///     }],
///     bucket: "destination_bucket",
///     key: "destination_key",
///     source: "source_bucket/source_key",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// test = aws.s3.ObjectCopy("test",
///     grants=[{
///         "uri": "http://acs.amazonaws.com/groups/global/AllUsers",
///         "type": "Group",
///         "permissions": ["READ"],
///     }],
///     bucket="destination_bucket",
///     key="destination_key",
///     source="source_bucket/source_key")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var test = new Aws.S3.ObjectCopy("test", new()
///     {
///         Grants = new[]
///         {
///             new Aws.S3.Inputs.ObjectCopyGrantArgs
///             {
///                 Uri = "http://acs.amazonaws.com/groups/global/AllUsers",
///                 Type = "Group",
///                 Permissions = new[]
///                 {
///                     "READ",
///                 },
///             },
///         },
///         Bucket = "destination_bucket",
///         Key = "destination_key",
///         Source = "source_bucket/source_key",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/s3"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := s3.NewObjectCopy(ctx, "test", &s3.ObjectCopyArgs{
/// 			Grants: s3.ObjectCopyGrantArray{
/// 				&s3.ObjectCopyGrantArgs{
/// 					Uri:  pulumi.String("http://acs.amazonaws.com/groups/global/AllUsers"),
/// 					Type: pulumi.String("Group"),
/// 					Permissions: pulumi.StringArray{
/// 						pulumi.String("READ"),
/// 					},
/// 				},
/// 			},
/// 			Bucket: pulumi.String("destination_bucket"),
/// 			Key:    pulumi.String("destination_key"),
/// 			Source: pulumi.String("source_bucket/source_key"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_s3_object_copy" "test" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   grant {
///     uri         = "http://acs.amazonaws.com/groups/global/AllUsers"
///     type        = "Group"
///     permissions = ["READ"]
///   }
///   bucket = "destination_bucket"
///   key    = "destination_key"
///   source = "source_bucket/source_key"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.s3.ObjectCopy;
/// import com.pulumi.aws.s3.ObjectCopyArgs;
/// import com.pulumi.aws.s3.inputs.ObjectCopyGrantArgs;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var test = new ObjectCopy("test", ObjectCopyArgs.builder()
///             .grants(ObjectCopyGrantArgs.builder()
///                 .uri("http://acs.amazonaws.com/groups/global/AllUsers")
///                 .type("Group")
///                 .permissions("READ")
///                 .build())
///             .bucket("destination_bucket")
///             .key("destination_key")
///             .source("source_bucket/source_key")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   test:
///     type: aws:s3:ObjectCopy
///     properties:
///       grants:
///         - uri: http://acs.amazonaws.com/groups/global/AllUsers
///           type: Group
///           permissions:
///             - READ
///       bucket: destination_bucket
///       key: destination_key
///       source: source_bucket/source_key
/// ```
///
///
/// ### Ignoring Provider `defaultTags`
///
/// S3 objects support a [maximum of 10 tags](https://docs.aws.amazon.com/AmazonS3/latest/userguide/object-tagging.html).
/// If the resource's own `tags` and the provider-level `defaultTags` would together lead to more than 10 tags on an S3 object copy, use the `overrideProvider` configuration block to suppress any provider-level `defaultTags`.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const test = new aws.s3.ObjectCopy("test", {
///     overrideProvider: {
///         defaultTags: {
///             tags: {},
///         },
///     },
///     bucket: "destination_bucket",
///     key: "destination_key",
///     source: "source_bucket/source_key",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// test = aws.s3.ObjectCopy("test",
///     override_provider={
///         "default_tags": {
///             "tags": {},
///         },
///     },
///     bucket="destination_bucket",
///     key="destination_key",
///     source="source_bucket/source_key")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var test = new Aws.S3.ObjectCopy("test", new()
///     {
///         OverrideProvider = new Aws.S3.Inputs.ObjectCopyOverrideProviderArgs
///         {
///             DefaultTags = new Aws.S3.Inputs.ObjectCopyOverrideProviderDefaultTagsArgs
///             {
///                 Tags = null,
///             },
///         },
///         Bucket = "destination_bucket",
///         Key = "destination_key",
///         Source = "source_bucket/source_key",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/s3"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := s3.NewObjectCopy(ctx, "test", &s3.ObjectCopyArgs{
/// 			OverrideProvider: &s3.ObjectCopyOverrideProviderArgs{
/// 				DefaultTags: &s3.ObjectCopyOverrideProviderDefaultTagsArgs{
/// 					Tags: pulumi.StringMap{},
/// 				},
/// 			},
/// 			Bucket: pulumi.String("destination_bucket"),
/// 			Key:    pulumi.String("destination_key"),
/// 			Source: pulumi.String("source_bucket/source_key"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_s3_object_copy" "test" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   override_provider {
///     default_tags {
///       tags = {}
///     }
///   }
///   bucket = "destination_bucket"
///   key    = "destination_key"
///   source = "source_bucket/source_key"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.s3.ObjectCopy;
/// import com.pulumi.aws.s3.ObjectCopyArgs;
/// import com.pulumi.aws.s3.inputs.ObjectCopyOverrideProviderArgs;
/// import com.pulumi.aws.s3.inputs.ObjectCopyOverrideProviderDefaultTagsArgs;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var test = new ObjectCopy("test", ObjectCopyArgs.builder()
///             .overrideProvider(ObjectCopyOverrideProviderArgs.builder()
///                 .defaultTags(ObjectCopyOverrideProviderDefaultTagsArgs.builder()
///                     .tags(Map.ofEntries(
///                     ))
///                     .build())
///                 .build())
///             .bucket("destination_bucket")
///             .key("destination_key")
///             .source("source_bucket/source_key")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   test:
///     type: aws:s3:ObjectCopy
///     properties:
///       overrideProvider:
///         defaultTags:
///           tags: {}
///       bucket: destination_bucket
///       key: destination_key
///       source: source_bucket/source_key
/// ```
class ObjectCopy extends pulumi.CustomResource {
  /// [Canned ACL](https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#canned-acl) to apply. Valid values are `private`, `public-read`, `public-read-write`, `authenticated-read`, `aws-exec-read`, `bucket-owner-read`, and `bucket-owner-full-control`. Conflicts with `grant`.
  late final pulumi.Output<String> acl;

  /// ARN of the object.
  late final pulumi.Output<String> arn;

  /// Name of the bucket to put the file in.
  late final pulumi.Output<String> bucket;

  /// Whether to use an S3 Bucket Key for object encryption with server-side encryption using KMS (SSE-KMS).
  late final pulumi.Output<bool> bucketKeyEnabled;

  /// Caching behavior along the request/reply chain. Read [w3c cacheControl](http://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.9) for further details.
  late final pulumi.Output<String> cacheControl;

  /// Algorithm used to create the checksum for the object. If a value is specified and the object is encrypted with KMS, you must have permission to use the `kms:Decrypt` action. Valid values: `CRC32`, `CRC32C`, `CRC64NVME`, `SHA1`, `SHA256`, `SHA512`, `MD5`, `XXHASH64`, `XXHASH3`, `XXHASH128`.
  late final pulumi.Output<String?> checksumAlgorithm;

  /// Base64-encoded, 32-bit CRC32 checksum of the object.
  late final pulumi.Output<String> checksumCrc32;

  /// Base64-encoded, 32-bit CRC32C checksum of the object.
  late final pulumi.Output<String> checksumCrc32c;

  /// Base64-encoded, 64-bit CRC64NVME checksum of the object.
  late final pulumi.Output<String> checksumCrc64nvme;

  /// Base64-encoded, 160-bit SHA-1 digest of the object.
  late final pulumi.Output<String> checksumSha1;

  /// Base64-encoded, 256-bit SHA-256 digest of the object.
  late final pulumi.Output<String> checksumSha256;

  /// Presentational information for the object. Read [w3c contentDisposition](http://www.w3.org/Protocols/rfc2616/rfc2616-sec19.html#sec19.5.1) for further information.
  late final pulumi.Output<String> contentDisposition;

  /// Content encodings that have been applied to the object and thus what decoding mechanisms must be applied to obtain the media-type referenced by the Content-Type header field. Read [w3c content encoding](http://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.11) for further information.
  late final pulumi.Output<String> contentEncoding;

  /// Language the content is in e.g., en-US or en-GB.
  late final pulumi.Output<String> contentLanguage;

  /// Standard MIME type describing the format of the object data, e.g., `application/octet-stream`. All Valid MIME Types are valid for this input.
  late final pulumi.Output<String> contentType;

  /// Copies the object if its entity tag (ETag) matches the specified tag.
  late final pulumi.Output<String?> copyIfMatch;

  /// Copies the object if it has been modified since the specified time, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  late final pulumi.Output<String?> copyIfModifiedSince;

  /// Copies the object if its entity tag (ETag) is different than the specified ETag.
  late final pulumi.Output<String?> copyIfNoneMatch;

  /// Copies the object if it hasn't been modified since the specified time, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  late final pulumi.Output<String?> copyIfUnmodifiedSince;

  /// Algorithm to use when encrypting the object (for example, AES256).
  late final pulumi.Output<String> customerAlgorithm;

  /// Customer-provided encryption key for Amazon S3 to use in encrypting data. This value is used to store the object and then it is discarded; Amazon S3 does not store the encryption key. The key must be appropriate for use with the algorithm specified in the x-amz-server-side-encryption-customer-algorithm header.
  late final pulumi.Output<String?> customerKey;

  /// 128-bit MD5 digest of the encryption key according to RFC 1321. Amazon S3 uses this header for a message integrity check to ensure that the encryption key was transmitted without error.
  late final pulumi.Output<String> customerKeyMd5;

  /// ETag generated for the object (an MD5 sum of the object content). For plaintext objects or objects encrypted with an AWS-managed key, the hash is an MD5 digest of the object data. For objects encrypted with a KMS key or objects created by either the Multipart Upload or Part Copy operation, the hash is not an MD5 digest, regardless of the method of encryption. More information on possible values can be found on [Common Response Headers](https://docs.aws.amazon.com/AmazonS3/latest/API/RESTCommonResponseHeaders.html).
  late final pulumi.Output<String> etag;

  /// Account ID of the expected destination bucket owner. If the destination bucket is owned by a different account, the request will fail with an HTTP 403 (Access Denied) error.
  late final pulumi.Output<String?> expectedBucketOwner;

  /// Account ID of the expected source bucket owner. If the source bucket is owned by a different account, the request will fail with an HTTP 403 (Access Denied) error.
  late final pulumi.Output<String?> expectedSourceBucketOwner;

  /// If the object expiration is configured, this attribute will be set.
  late final pulumi.Output<String> expiration;

  /// Date and time at which the object is no longer cacheable, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  late final pulumi.Output<String?> expires;

  /// Allow the object to be deleted by removing any legal hold on any object version. Default is `false`. This value should be set to `true` only if the bucket has S3 object lock enabled.
  late final pulumi.Output<bool?> forceDestroy;

  /// Configuration block for header grants. Documented below. Conflicts with `acl`.
  late final pulumi.Output<List<ObjectCopyGrant>?> grants;

  /// Name of the object once it is in the bucket.
  late final pulumi.Output<String> key;

  /// AWS KMS Encryption Context to use for object encryption. The value is a base64-encoded UTF-8 string holding JSON with the encryption context key-value pairs.
  late final pulumi.Output<String> kmsEncryptionContext;

  /// AWS KMS Key ARN to use for object encryption. This value is a fully qualified **ARN** of the KMS Key. If using `aws.kms.Key`, use the exported `arn` attribute: `kmsKeyId = aws_kms_key.foo.arn`
  late final pulumi.Output<String> kmsKeyId;

  /// Returns the date that the object was last modified, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  late final pulumi.Output<String> lastModified;

  /// Map of keys/values to provision metadata (will be automatically prefixed by `x-amz-meta-`, note that only lowercase label are currently supported by the AWS Go API).
  late final pulumi.Output<Map<String, String>> metadata;

  /// Whether the metadata is copied from the source object or replaced with metadata provided in the request. Valid values are `COPY` and `REPLACE`.
  late final pulumi.Output<String?> metadataDirective;

  /// [Event hold](https://docs.aws.amazon.com/AmazonS3/latest/userguide/object-lock-overview.html) status to apply to this object. Valid values are `ON` and `OFF`. Requires `objectLockMode`. An event hold duration must not be set while this is `OFF`.
  late final pulumi.Output<String> objectLockEventHold;

  /// Number of days the object remains protected after its event hold is released. Valid values are between `1` and `36500`. Conflicts with `objectLockEventHoldDurationYears`.
  late final pulumi.Output<int> objectLockEventHoldDurationDays;

  /// Number of years the object remains protected after its event hold is released. Valid values are between `1` and `100`. Conflicts with `objectLockEventHoldDurationDays`.
  late final pulumi.Output<int> objectLockEventHoldDurationYears;

  /// [Legal hold](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html#object-lock-legal-holds) status to apply to the specified object. Valid values are `ON` and `OFF`.
  late final pulumi.Output<String> objectLockLegalHoldStatus;

  /// Object lock [retention mode](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html#object-lock-retention-modes) that you want to apply to this object. Valid values are `GOVERNANCE` and `COMPLIANCE`.
  late final pulumi.Output<String> objectLockMode;

  /// Date and time, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8), when this object's object lock will [expire](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html#object-lock-retention-periods).
  late final pulumi.Output<String> objectLockRetainUntilDate;
  late final pulumi.Output<ObjectCopyOverrideProvider?> overrideProvider;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// If present, indicates that the requester was successfully charged for the request.
  late final pulumi.Output<bool> requestCharged;

  /// Confirms that the requester knows that they will be charged for the request. Bucket owners need not specify this parameter in their requests. For information about downloading objects from requester pays buckets, see Downloading Objects in Requestor Pays Buckets (https://docs.aws.amazon.com/AmazonS3/latest/dev/ObjectsinRequesterPaysBuckets.html) in the Amazon S3 Developer Guide. If included, the only valid value is `requester`.
  late final pulumi.Output<String?> requestPayer;

  /// Server-side encryption of the object in S3. Valid values are `AES256` and `aws:kms`.
  late final pulumi.Output<String> serverSideEncryption;

  /// Source object for the copy operation. You specify the value in one of two formats. For objects not accessed through an access point, specify the name of the source bucket and the key of the source object, separated by a slash (`/`). For example, `testbucket/test1.json`. For objects accessed through access points, specify the ARN of the object as accessed through the access point, in the format `arn:aws:s3:&lt;Region&gt;:&lt;account-id&gt;:accesspoint/&lt;access-point-name&gt;/object/&lt;key&gt;`. For example, `arn:aws:s3:us-west-2:9999912999:accesspoint/my-access-point/object/testbucket/test1.json`.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> source;

  /// Algorithm to use when decrypting the source object (for example, AES256).
  late final pulumi.Output<String?> sourceCustomerAlgorithm;

  /// Customer-provided encryption key for Amazon S3 to use to decrypt the source object. The encryption key provided in this header must be one that was used when the source object was created.
  late final pulumi.Output<String?> sourceCustomerKey;

  /// 128-bit MD5 digest of the encryption key according to RFC 1321. Amazon S3 uses this header for a message integrity check to ensure that the encryption key was transmitted without error.
  late final pulumi.Output<String?> sourceCustomerKeyMd5;

  /// Version of the copied object in the source bucket.
  late final pulumi.Output<String> sourceVersionId;

  /// Desired [storage class](https://docs.aws.amazon.com/AmazonS3/latest/API/API_CopyObject.html#AmazonS3-CopyObject-request-header-StorageClass) for the object. Defaults to `STANDARD`.
  late final pulumi.Output<String> storageClass;

  /// Whether the object tag-set is copied from the source object or replaced with tag-set provided in the request. Valid values are `COPY` and `REPLACE`.
  late final pulumi.Output<String?> taggingDirective;

  /// Map of tags to assign to the object. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Version ID of the newly created copy.
  late final pulumi.Output<String> versionId;

  /// Target URL for [website redirect](http://docs.aws.amazon.com/AmazonS3/latest/dev/how-to-page-redirect.html).
  ///
  /// &gt; **NOTE:** While an event hold is active, S3 advances `objectLockRetainUntilDate` and freezes it on release. A configured date is a minimum rather than an exact value: once an event hold is in effect, whether configured or inherited from the bucket's `defaultEventHold`, a configured date that the reported date has already passed is ignored, including after release.
  late final pulumi.Output<String> websiteRedirect;

  /// Creates a new [ObjectCopy].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ObjectCopy]. {@macro pulumi_s3_object_copy_object_copy_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ObjectCopy(
    String name, {
    ObjectCopyArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:s3/objectCopy:ObjectCopy',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
         additionalSecretOutputs: const [
           'customerKey',
           'kmsEncryptionContext',
           'kmsKeyId',
           'sourceCustomerKey',
         ],
       ) {
    acl = registerOutput<String>('acl');
    arn = registerOutput<String>('arn');
    bucket = registerOutput<String>('bucket');
    bucketKeyEnabled = registerOutput<bool>('bucketKeyEnabled');
    cacheControl = registerOutput<String>('cacheControl');
    checksumAlgorithm = registerOutput<String?>('checksumAlgorithm');
    checksumCrc32 = registerOutput<String>('checksumCrc32');
    checksumCrc32c = registerOutput<String>('checksumCrc32c');
    checksumCrc64nvme = registerOutput<String>('checksumCrc64nvme');
    checksumSha1 = registerOutput<String>('checksumSha1');
    checksumSha256 = registerOutput<String>('checksumSha256');
    contentDisposition = registerOutput<String>('contentDisposition');
    contentEncoding = registerOutput<String>('contentEncoding');
    contentLanguage = registerOutput<String>('contentLanguage');
    contentType = registerOutput<String>('contentType');
    copyIfMatch = registerOutput<String?>('copyIfMatch');
    copyIfModifiedSince = registerOutput<String?>('copyIfModifiedSince');
    copyIfNoneMatch = registerOutput<String?>('copyIfNoneMatch');
    copyIfUnmodifiedSince = registerOutput<String?>('copyIfUnmodifiedSince');
    customerAlgorithm = registerOutput<String>('customerAlgorithm');
    customerKey = registerOutput<String?>('customerKey', isSecret: true);
    customerKeyMd5 = registerOutput<String>('customerKeyMd5');
    etag = registerOutput<String>('etag');
    expectedBucketOwner = registerOutput<String?>('expectedBucketOwner');
    expectedSourceBucketOwner = registerOutput<String?>(
      'expectedSourceBucketOwner',
    );
    expiration = registerOutput<String>('expiration');
    expires = registerOutput<String?>('expires');
    forceDestroy = registerOutput<bool?>('forceDestroy');
    grants = registerOutput<List<ObjectCopyGrant>?>(
      'grants',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, ObjectCopyGrant.fromMap),
      ),
    );
    key = registerOutput<String>('key');
    kmsEncryptionContext = registerOutput<String>(
      'kmsEncryptionContext',
      isSecret: true,
    );
    kmsKeyId = registerOutput<String>('kmsKeyId', isSecret: true);
    lastModified = registerOutput<String>('lastModified');
    metadata = registerOutput<Map<String, String>>(
      'metadata',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    metadataDirective = registerOutput<String?>('metadataDirective');
    objectLockEventHold = registerOutput<String>('objectLockEventHold');
    objectLockEventHoldDurationDays = registerOutput<int>(
      'objectLockEventHoldDurationDays',
    );
    objectLockEventHoldDurationYears = registerOutput<int>(
      'objectLockEventHoldDurationYears',
    );
    objectLockLegalHoldStatus = registerOutput<String>(
      'objectLockLegalHoldStatus',
    );
    objectLockMode = registerOutput<String>('objectLockMode');
    objectLockRetainUntilDate = registerOutput<String>(
      'objectLockRetainUntilDate',
    );
    overrideProvider = registerOutput<ObjectCopyOverrideProvider?>(
      'overrideProvider',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, ObjectCopyOverrideProvider.fromMap),
    );
    region = registerOutput<String>('region');
    requestCharged = registerOutput<bool>('requestCharged');
    requestPayer = registerOutput<String?>('requestPayer');
    serverSideEncryption = registerOutput<String>('serverSideEncryption');
    source = registerOutput<String>('source');
    sourceCustomerAlgorithm = registerOutput<String?>(
      'sourceCustomerAlgorithm',
    );
    sourceCustomerKey = registerOutput<String?>(
      'sourceCustomerKey',
      isSecret: true,
    );
    sourceCustomerKeyMd5 = registerOutput<String?>('sourceCustomerKeyMd5');
    sourceVersionId = registerOutput<String>('sourceVersionId');
    storageClass = registerOutput<String>('storageClass');
    taggingDirective = registerOutput<String?>('taggingDirective');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    versionId = registerOutput<String>('versionId');
    websiteRedirect = registerOutput<String>('websiteRedirect');
  }

  /// Gets an existing [ObjectCopy] resource's state with the given [name] and [id].
  static ObjectCopy get(
    String name,
    pulumi.Input<String> id, {
    ObjectCopyState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ObjectCopy._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ObjectCopy._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:s3/objectCopy:ObjectCopy',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    acl = registerOutput<String>('acl');
    arn = registerOutput<String>('arn');
    bucket = registerOutput<String>('bucket');
    bucketKeyEnabled = registerOutput<bool>('bucketKeyEnabled');
    cacheControl = registerOutput<String>('cacheControl');
    checksumAlgorithm = registerOutput<String?>('checksumAlgorithm');
    checksumCrc32 = registerOutput<String>('checksumCrc32');
    checksumCrc32c = registerOutput<String>('checksumCrc32c');
    checksumCrc64nvme = registerOutput<String>('checksumCrc64nvme');
    checksumSha1 = registerOutput<String>('checksumSha1');
    checksumSha256 = registerOutput<String>('checksumSha256');
    contentDisposition = registerOutput<String>('contentDisposition');
    contentEncoding = registerOutput<String>('contentEncoding');
    contentLanguage = registerOutput<String>('contentLanguage');
    contentType = registerOutput<String>('contentType');
    copyIfMatch = registerOutput<String?>('copyIfMatch');
    copyIfModifiedSince = registerOutput<String?>('copyIfModifiedSince');
    copyIfNoneMatch = registerOutput<String?>('copyIfNoneMatch');
    copyIfUnmodifiedSince = registerOutput<String?>('copyIfUnmodifiedSince');
    customerAlgorithm = registerOutput<String>('customerAlgorithm');
    customerKey = registerOutput<String?>('customerKey', isSecret: true);
    customerKeyMd5 = registerOutput<String>('customerKeyMd5');
    etag = registerOutput<String>('etag');
    expectedBucketOwner = registerOutput<String?>('expectedBucketOwner');
    expectedSourceBucketOwner = registerOutput<String?>(
      'expectedSourceBucketOwner',
    );
    expiration = registerOutput<String>('expiration');
    expires = registerOutput<String?>('expires');
    forceDestroy = registerOutput<bool?>('forceDestroy');
    grants = registerOutput<List<ObjectCopyGrant>?>(
      'grants',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, ObjectCopyGrant.fromMap),
      ),
    );
    key = registerOutput<String>('key');
    kmsEncryptionContext = registerOutput<String>(
      'kmsEncryptionContext',
      isSecret: true,
    );
    kmsKeyId = registerOutput<String>('kmsKeyId', isSecret: true);
    lastModified = registerOutput<String>('lastModified');
    metadata = registerOutput<Map<String, String>>(
      'metadata',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    metadataDirective = registerOutput<String?>('metadataDirective');
    objectLockEventHold = registerOutput<String>('objectLockEventHold');
    objectLockEventHoldDurationDays = registerOutput<int>(
      'objectLockEventHoldDurationDays',
    );
    objectLockEventHoldDurationYears = registerOutput<int>(
      'objectLockEventHoldDurationYears',
    );
    objectLockLegalHoldStatus = registerOutput<String>(
      'objectLockLegalHoldStatus',
    );
    objectLockMode = registerOutput<String>('objectLockMode');
    objectLockRetainUntilDate = registerOutput<String>(
      'objectLockRetainUntilDate',
    );
    overrideProvider = registerOutput<ObjectCopyOverrideProvider?>(
      'overrideProvider',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, ObjectCopyOverrideProvider.fromMap),
    );
    region = registerOutput<String>('region');
    requestCharged = registerOutput<bool>('requestCharged');
    requestPayer = registerOutput<String?>('requestPayer');
    serverSideEncryption = registerOutput<String>('serverSideEncryption');
    source = registerOutput<String>('source');
    sourceCustomerAlgorithm = registerOutput<String?>(
      'sourceCustomerAlgorithm',
    );
    sourceCustomerKey = registerOutput<String?>(
      'sourceCustomerKey',
      isSecret: true,
    );
    sourceCustomerKeyMd5 = registerOutput<String?>('sourceCustomerKeyMd5');
    sourceVersionId = registerOutput<String>('sourceVersionId');
    storageClass = registerOutput<String>('storageClass');
    taggingDirective = registerOutput<String?>('taggingDirective');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    versionId = registerOutput<String>('versionId');
    websiteRedirect = registerOutput<String>('websiteRedirect');
  }

  /// Creates a typed reference to an existing [ObjectCopy] resource.
  ObjectCopy.reference(String urn)
    : super(
        'aws:s3/objectCopy:ObjectCopy',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const [
          'customerKey',
          'kmsEncryptionContext',
          'kmsKeyId',
          'sourceCustomerKey',
        ],
        isResourceReference: true,
      ) {
    acl = registerOutput<String>('acl');
    arn = registerOutput<String>('arn');
    bucket = registerOutput<String>('bucket');
    bucketKeyEnabled = registerOutput<bool>('bucketKeyEnabled');
    cacheControl = registerOutput<String>('cacheControl');
    checksumAlgorithm = registerOutput<String?>('checksumAlgorithm');
    checksumCrc32 = registerOutput<String>('checksumCrc32');
    checksumCrc32c = registerOutput<String>('checksumCrc32c');
    checksumCrc64nvme = registerOutput<String>('checksumCrc64nvme');
    checksumSha1 = registerOutput<String>('checksumSha1');
    checksumSha256 = registerOutput<String>('checksumSha256');
    contentDisposition = registerOutput<String>('contentDisposition');
    contentEncoding = registerOutput<String>('contentEncoding');
    contentLanguage = registerOutput<String>('contentLanguage');
    contentType = registerOutput<String>('contentType');
    copyIfMatch = registerOutput<String?>('copyIfMatch');
    copyIfModifiedSince = registerOutput<String?>('copyIfModifiedSince');
    copyIfNoneMatch = registerOutput<String?>('copyIfNoneMatch');
    copyIfUnmodifiedSince = registerOutput<String?>('copyIfUnmodifiedSince');
    customerAlgorithm = registerOutput<String>('customerAlgorithm');
    customerKey = registerOutput<String?>('customerKey', isSecret: true);
    customerKeyMd5 = registerOutput<String>('customerKeyMd5');
    etag = registerOutput<String>('etag');
    expectedBucketOwner = registerOutput<String?>('expectedBucketOwner');
    expectedSourceBucketOwner = registerOutput<String?>(
      'expectedSourceBucketOwner',
    );
    expiration = registerOutput<String>('expiration');
    expires = registerOutput<String?>('expires');
    forceDestroy = registerOutput<bool?>('forceDestroy');
    grants = registerOutput<List<ObjectCopyGrant>?>(
      'grants',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, ObjectCopyGrant.fromMap),
      ),
    );
    key = registerOutput<String>('key');
    kmsEncryptionContext = registerOutput<String>(
      'kmsEncryptionContext',
      isSecret: true,
    );
    kmsKeyId = registerOutput<String>('kmsKeyId', isSecret: true);
    lastModified = registerOutput<String>('lastModified');
    metadata = registerOutput<Map<String, String>>(
      'metadata',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    metadataDirective = registerOutput<String?>('metadataDirective');
    objectLockEventHold = registerOutput<String>('objectLockEventHold');
    objectLockEventHoldDurationDays = registerOutput<int>(
      'objectLockEventHoldDurationDays',
    );
    objectLockEventHoldDurationYears = registerOutput<int>(
      'objectLockEventHoldDurationYears',
    );
    objectLockLegalHoldStatus = registerOutput<String>(
      'objectLockLegalHoldStatus',
    );
    objectLockMode = registerOutput<String>('objectLockMode');
    objectLockRetainUntilDate = registerOutput<String>(
      'objectLockRetainUntilDate',
    );
    overrideProvider = registerOutput<ObjectCopyOverrideProvider?>(
      'overrideProvider',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, ObjectCopyOverrideProvider.fromMap),
    );
    region = registerOutput<String>('region');
    requestCharged = registerOutput<bool>('requestCharged');
    requestPayer = registerOutput<String?>('requestPayer');
    serverSideEncryption = registerOutput<String>('serverSideEncryption');
    source = registerOutput<String>('source');
    sourceCustomerAlgorithm = registerOutput<String?>(
      'sourceCustomerAlgorithm',
    );
    sourceCustomerKey = registerOutput<String?>(
      'sourceCustomerKey',
      isSecret: true,
    );
    sourceCustomerKeyMd5 = registerOutput<String?>('sourceCustomerKeyMd5');
    sourceVersionId = registerOutput<String>('sourceVersionId');
    storageClass = registerOutput<String>('storageClass');
    taggingDirective = registerOutput<String?>('taggingDirective');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    versionId = registerOutput<String>('versionId');
    websiteRedirect = registerOutput<String>('websiteRedirect');
  }
}
