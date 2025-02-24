import 'dart:io';

import '../../../../domain/core/failures/value_object/value_failure.dart';
import '../../../../domain/core/failures/value_object/value_validator.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../../application/core/utils/enums.dart';
import '../../exception/custom_exception.dart';

@immutable
abstract class ValueObjet<T> extends Equatable {
  const ValueObjet();

  Either<ValueFailure<String>, T> get value;

  bool isValid() => value.isRight();

  /// Throws [CustomException] containing the [ValueFailure]
  T getOrCrash() {
    // id = identity same as writeing (right) => right
    return value.fold(
        (l) => throw CustomException(errMsg: 'Unexpected value at $T'), id);
  }

  ValueFailure? get getFailure => value.fold(id, (r) => null);

  T? get getValue => value.fold((l) => null, id);

  @override
  List<Object> get props => [value];

  @override
  String toString() => 'Value($value)';
}

class PostUrl extends ValueObjet<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  final PostLinkType? urlType;

  factory PostUrl({
    required String value,
    PostLinkType? urlType,
  }) =>
      PostUrl._(
        value: validateUrl(value: value, urlType: urlType),
        urlType: urlType,
      );

  const PostUrl._({
    required this.value,
    required this.urlType,
  });
}

class GiveawayName extends ValueObjet<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory GiveawayName(String value) =>
      GiveawayName._(validateGiveawayName(value));

  const GiveawayName._(this.value);
}

class Thumbnail extends ValueObjet<File> {
  @override
  final Either<ValueFailure<String>, File> value;

  factory Thumbnail(File? value) => Thumbnail._(validateThumbnail(value));

  const Thumbnail._(this.value);
}

class SelectedDate extends ValueObjet<DateTime> {
  @override
  final Either<ValueFailure<String>, DateTime> value;

  factory SelectedDate(DateTime? value) =>
      SelectedDate._(validateSelectedDate(value));

  const SelectedDate._(this.value);
}

class SelectedTime extends ValueObjet<TimeOfDay> {
  @override
  final Either<ValueFailure<String>, TimeOfDay> value;

  factory SelectedTime(TimeOfDay? value) =>
      SelectedTime._(validateSelectedTime(value));

  const SelectedTime._(this.value);
}

class GiveawayValue extends ValueObjet<num> {
  @override
  final Either<ValueFailure<String>, num> value;

  factory GiveawayValue(String value) =>
      GiveawayValue._(validateGiveawayValue(value));

  const GiveawayValue._(this.value);
}

// class Keyword extends ValueObjet<String> {
//   @override
//   final Either<ValueFailure<String>, String> value;

//   factory Keyword(String value) => Keyword._(validateKeyword(value));

//   const Keyword._(this.value);
// }

// class UnwantedWord extends ValueObjet<num> {
//   @override
//   final Either<ValueFailure<String>, num> value;

//   factory UnwantedWord(String value) =>
//       UnwantedWord._(validateUnwantedWord(value));

//   const UnwantedWord._(this.value);
// }

class ProfileLink extends ValueObjet<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  final PostLinkType? urlType;

  factory ProfileLink({
    required String value,
    PostLinkType? urlType,
  }) =>
      ProfileLink._(
          value: validateProfileLink(value: value, urlType: urlType),
          urlType: urlType);

  const ProfileLink._({
    required this.value,
    required this.urlType,
  });
}

class Mail extends ValueObjet<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory Mail(String value) => Mail._(validateMail(value));

  const Mail._(this.value);
}

class Name extends ValueObjet<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory Name(String value) => Name._(validateName(value));

  const Name._(this.value);
}

class Password extends ValueObjet<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory Password(String value) => Password._(validatePassword(value));

  const Password._(this.value);
}

class ConfirmPassword extends ValueObjet<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory ConfirmPassword({
    required Password password,
    required String value,
  }) =>
      ConfirmPassword._(validateConfirmPassword(password, value));

  const ConfirmPassword._(this.value);
}

class OTP extends ValueObjet<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory OTP(String value) => OTP._(validateOTP(value));

  const OTP._(this.value);
}

class WhatToComment extends ValueObjet<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory WhatToComment(String value) => WhatToComment._(validateWhatToComment(value));

  const WhatToComment._(this.value);
}