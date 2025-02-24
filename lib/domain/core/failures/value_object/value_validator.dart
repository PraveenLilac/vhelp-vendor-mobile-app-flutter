import 'dart:io';

import '../../../../domain/core/failures/value_object/value_failure.dart';
import '../../../../domain/core/failures/value_object/value_object.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import '../../../../application/core/utils/enums.dart';


Either<ValueFailure<String>, String> validateUrl({
  required String value,
  PostLinkType? urlType,
}) {
  bool isValid;
  switch (urlType) {
    case PostLinkType.instagram:
      // isValid = isValidInstagramPostLink(value);
      break;
    case PostLinkType.youtube:
      // isValid = isValidYouTubeVideoLink(value);
      break;
    case PostLinkType.facebook:
      // isValid = isValidFacebookPostLink(value);
      break;
    case PostLinkType.tiktok:
      // isValid = isValidTikTokVideoLink(value);
      break;
    case PostLinkType.unknown:
    case null:
      // Optionally, add a general URL validation or return error for missing type
      return left(const ValueFailure.invalidValue(
          'URL type is required for validation'));
  }

  // if (!isValid) {
  //   return left(
  //     ValueFailure.invalidValue(
  //         'The URL is not a valid ${urlType.toString().split('.').last} link.'),
  //   );
  // }
  return right(value);
}

Either<ValueFailure<String>, String> validateGiveawayName(String value) {
  if (value.isEmpty || value.length < 3) {
    return left(
      const ValueFailure.invalidValue('Enter a valid giveaway name'),
    );
  }
  return right(value);
}

Either<ValueFailure<String>, File> validateThumbnail(File? value) {
  if (value == null) {
    return left(
      const ValueFailure.invalidValue('Upload file'),
    );
  }
  return right(value);
}

Either<ValueFailure<String>, DateTime> validateSelectedDate(DateTime? value) {
  if (value == null) {
    return left(
      const ValueFailure.invalidValue('Select Date'),
    );
  }

  return right(value);
}

Either<ValueFailure<String>, TimeOfDay> validateSelectedTime(TimeOfDay? value) {
  if (value == null) {
    return left(
      const ValueFailure.invalidValue('Select '),
    );
  }
  final now = TimeOfDay.now();
  final nowDateTime = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    now.hour,
    now.minute,
  );

  final compareDateTime = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    value.hour,
    value.minute,
  );
  if (compareDateTime.isBefore(nowDateTime)) {
    return left(
      const ValueFailure.invalidValue('Select a valid time'),
    );
  }
  return right(value);
}

Either<ValueFailure<String>, num> validateGiveawayValue(String value) {
  if (value.isEmpty) {
    return left(
      const ValueFailure.invalidValue('Value cannot be empty'),
    );
  }

  if (num.tryParse(value) == null) {
    return left(
      const ValueFailure.invalidValue('Enter a valid number'),
    );
  }
  return right(num.parse(value));
}

Either<ValueFailure<String>, String> validateProfileLink({
  required String value,
  PostLinkType? urlType,
}) {
  if (value.isEmpty || value.length < 3) {
    return left(
      const ValueFailure.invalidValue('Enter a valid url'),
    );
  }
  return right(value);
}

Either<ValueFailure<String>, String> validateName(String name) {
  if (name.isEmpty || name.length < 3) {
    return left(
      const ValueFailure.invalidValue('Enter a valid name'),
    );
  }
  return right(name);
}

Either<ValueFailure<String>, String> validateMail(String mail) {
  final RegExp emailRegExp =
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

  if (!emailRegExp.hasMatch(mail)) {
    return left(
      const ValueFailure.invalidValue('Enter a valid mail'),
    );
  }
  return right(mail);
}

Either<ValueFailure<String>, String> validatePassword(String password) {
  // Check if the password has at least 8 characters
  if (password.length < 8) {
    return left(
      const ValueFailure.invalidValue(
          'Password must be at least 8 characters long.'),
    );
  }

  // Check if the password contains at least one letter (a-z or A-Z)
  if (!RegExp(r'[A-Za-z]').hasMatch(password)) {
    return left(
      const ValueFailure.invalidValue(
          'Password must contain at least one letter.'),
    );
  }

  // Check if the password contains at least one digit (0-9)
  if (!RegExp(r'\d').hasMatch(password)) {
    return left(
      const ValueFailure.invalidValue(
          'Password must contain at least one number.'),
    );
  }

  // Check if the password contains at least one special character
  if (!RegExp(r'[@$!%*#?&]').hasMatch(password)) {
    return left(
      const ValueFailure.invalidValue(
        'Password must contain at least one special character (@, \$, !, %, *, #, ?, &).',
      ),
    );
  }

  // If all conditions are satisfied, return the valid password
  return right(password);
}

Either<ValueFailure<String>, String> validateConfirmPassword(
  Password password,
  String value,
) {
  if (!password.isValid()) {
    return left(
      const ValueFailure.invalidValue('Enter a valid password'),
    );
  }

  if (!password.getValue!.contains(value)) {
    return left(
      const ValueFailure.invalidValue('Password not matching'),
    );
  }
  return right(value);
}

Either<ValueFailure<String>, String> validateOTP(String otp) {
  if (otp.length < 4) {
    return left(
      const ValueFailure.invalidValue('Enter a valid otp'),
    );
  }
  return right(otp);
}

Either<ValueFailure<String>, String> validateWhatToComment(String value) {
  if (value.isEmpty) {
    return left(
      const ValueFailure.invalidValue('Enter a valid value'),
    );
  }
  return right(value);
}
