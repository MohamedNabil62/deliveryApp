import 'package:delivery/features/home/data/model/orders_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('OrderModel parses the orders payload', () {
    final model = OrderModel.fromJson(<String, dynamic>{
      'status': true,
      'data': <dynamic>[
        <String, dynamic>{
          'id': 1,
          'date': '2026-12-27',
          'description_one': 'First order',
          'description_two': 'Second line',
          'price': 250,
          'staff_names': 'Ahmed',
          'driver_id': 3,
          'created_at': '2026-12-27 10:00',
          'updated_at': '2026-12-27 11:00',
        },
      ],
    });

    expect(model.status, isTrue);
    expect(model.orderData, hasLength(1));
    expect(model.orderData!.first.descriptionOne, 'First order');
    expect(model.orderData!.first.price, 250);
    expect(model.orderData!.first.teamId, isNull);
    expect(model.orderData!.first.driver, isNull);
  });

  test('OrderModel falls back to empty values for missing fields', () {
    final model = OrderModel.fromJson(<String, dynamic>{
      'status': false,
      'data': <dynamic>[<String, dynamic>{}],
    });

    expect(model.status, isFalse);
    expect(model.orderData!.first.id, 0);
    expect(model.orderData!.first.date, '');
  });
}
