
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/validators.dart';

void main() {
  group('Name Validation Tests', () {
    test('Valid name should return null', () {
      expect(Validators.validateName('Deanne'), isNull);
    });

    test('Name with less than 3 characters should show error', () {
      expect(
        Validators.validateName('Jo'),
        'Name must have at least 3 characters',
      );
    });

    test('Empty name should show error', () {
      expect(
        Validators.validateName(''),
        'Name must have at least 3 characters',
      );
    });
  });

  group('Phone Validation Tests', () {
    test('Valid 10-digit phone number should return null', () {
      expect(Validators.validatePhone('0123456789'), isNull);
    });

    test('Valid 11-digit phone number should return null', () {
      expect(Validators.validatePhone('01234567890'), isNull);
    });

    test('Invalid phone number should show error', () {
      expect(
        Validators.validatePhone('12345'),
        'Use 10 or 11 digits, numbers only',
      );
    });

    test('Phone number with letters should show error', () {
      expect(
        Validators.validatePhone('01234abcde'),
        'Use 10 or 11 digits, numbers only',
      );
    });
  });
}
