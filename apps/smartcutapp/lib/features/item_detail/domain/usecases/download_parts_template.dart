import 'dart:typed_data';

import 'package:board_cut/core/core.dart';
import 'package:fpdart/fpdart.dart';

import '../repositories/item_detail_repository.dart';

class DownloadPartsTemplate {
  const DownloadPartsTemplate(this.repository);

  final ItemDetailRepository repository;

  Future<Either<Failure, Uint8List>> call() =>
      repository.downloadPartsTemplate();
}
