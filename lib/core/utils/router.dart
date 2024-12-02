import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:secondhand_ecommerce/data/entities/delivery_address_models/delivery_address_models.dart';
import 'package:secondhand_ecommerce/data/entities/order_dummies/order_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/product_detail_models/product_detail_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/presentation/add_delivery_address/pages/add_delivery_address_page.dart';
import 'package:secondhand_ecommerce/presentation/add_payment_method/pages/add_payment_method_page.dart';
import 'package:secondhand_ecommerce/presentation/add_product/pages/add_product_page.dart';

import 'package:secondhand_ecommerce/presentation/chat_detail/pages/chat_detail_page.dart';
import 'package:secondhand_ecommerce/presentation/delivery_address/pages/delivery_address_page.dart';
import 'package:secondhand_ecommerce/presentation/earning_history/pages/earning_history_page.dart';
import 'package:secondhand_ecommerce/presentation/edit_profile/pages/edit_profile_page.dart';

import 'package:secondhand_ecommerce/presentation/checkout/pages/checkout_page.dart';
import 'package:secondhand_ecommerce/presentation/how_to_pay/pages/how_to_pay_page.dart';
import 'package:secondhand_ecommerce/presentation/language/pages/language_page.dart';
import 'package:secondhand_ecommerce/presentation/meetup_location/pages/meetup_location_page.dart';
import 'package:secondhand_ecommerce/presentation/my_earnings/pages/my_earnings_page.dart';
import 'package:secondhand_ecommerce/presentation/my_order/pages/my_order_page.dart';
import 'package:secondhand_ecommerce/presentation/new_order/pages/new_order_page.dart';
import 'package:secondhand_ecommerce/presentation/on_boarding/pages/onboarding_page.dart';
import 'package:secondhand_ecommerce/presentation/order_detail/pages/order_detail_page.dart';
import 'package:secondhand_ecommerce/presentation/payment_method/pages/payment_method_page.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/pages/product_detail_page.dart';
import 'package:secondhand_ecommerce/presentation/setting/pages/setting_page.dart';
import 'package:secondhand_ecommerce/presentation/shop/pages/shop_page.dart';
import 'package:secondhand_ecommerce/presentation/signin/pages/signin_page.dart';
import 'package:secondhand_ecommerce/presentation/signup/pages/signup_page.dart';
import 'package:secondhand_ecommerce/presentation/user_rating/pages/user_rating_page.dart';
import 'package:secondhand_ecommerce/presentation/view_insight/pages/view_insight_page.dart';
import 'package:secondhand_ecommerce/presentation/wishlist/pages/wishlist_page.dart';
import 'package:secondhand_ecommerce/presentation/withdrawl/pages/withdrawl_page.dart';
import 'package:secondhand_ecommerce/presentation/withdrawl_confirmation/pages/withdrawl_confirmation_page.dart';
import 'package:secondhand_ecommerce/presentation/withdrawl_progress/pages/withdrawl_progress_page.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const OnboardingPage();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'sign-up',
          builder: (BuildContext context, GoRouterState state) {
            return const SignupPage();
          },
        ),
        GoRoute(
          path: 'shop-now',
          builder: (BuildContext context, GoRouterState state) {
            return const ShopPage();
          },
        ),
        GoRoute(
          path: 'sign-in',
          builder: (BuildContext context, GoRouterState state) {
            return const SigninPage();
          },
        ),
        GoRoute(
          path: 'wishlist',
          builder: (BuildContext context, GoRouterState state) {
            return const WishlistPage();
          },
        ),
        GoRoute(
          path: 'product-detail',
          builder: (BuildContext context, GoRouterState state) {
            var extra = state.extra as Map<String, dynamic>;
            var product = extra['product'] as ProductData;
            return ProductDetailPage(
              productDetail: product,
            );
          },
        ),
        GoRoute(
          path: 'add-product',
          builder: (BuildContext context, GoRouterState state) {
            return const AddProductPage();
          },
        ),
        GoRoute(
          path: 'setting',
          builder: (BuildContext context, GoRouterState state) {
            return const SettingPage();
          },
        ),
        GoRoute(
          path: 'new-order',
          builder: (BuildContext context, GoRouterState state) {
            return const NewOrderPage();
          },
        ),
        GoRoute(
          path: 'my-order',
          builder: (BuildContext context, GoRouterState state) {
            return const MyOrderPage();
          },
        ),
        GoRoute(
          path: 'order-detail',
          builder: (BuildContext context, GoRouterState state) {
            var extra = state.extra as Map<String, dynamic>;
            var order = extra['order'] as OrderDummies;
            return OrderDetailPage(
              order: order,
            );
          },
        ),
        GoRoute(
          path: 'chat-detail',
          builder: (BuildContext context, GoRouterState state) {
            var extra = state.extra as Map<String, dynamic>;
            // var seller = extra['productSeller'] as ProductSeller?;
            var product = extra['productData'] as ProductDetailModels?;
            var chatId = extra['chatId'] as String;
            final secondId = extra['secondId'] as String;
            final productId = extra['productId'] as String;
            final secondUsername = extra['secondUsername'] as String;

            return ChatDetailPage(
              // seller: seller,p
              productData: product,
              chatId: chatId,
              secondId: secondId,
              productId: productId,
              secondUsername: secondUsername,
            );
          },
        ),
        GoRoute(
          path: 'delivery-address',
          builder: (BuildContext context, GoRouterState state) {
            var extra = state.extra as Map<String, dynamic>?;
            var productDetail = extra != null
                ? extra['productDetail'] as ProductDetailModels?
                : null;
            return DeliveryAddressPage(
              productDetail: productDetail,
            );
          },
        ),
        GoRoute(
          path: 'add-delivery-address',
          builder: (BuildContext context, GoRouterState state) {
            return const AddDeliveryAddressPage();
          },
        ),
        GoRoute(
          path: 'my-earnings',
          builder: (BuildContext context, GoRouterState state) {
            return const MyEarningsPage();
          },
        ),
        GoRoute(
          path: 'earning-history',
          builder: (BuildContext context, GoRouterState state) {
            return const EarningHistoryPage();
          },
        ),
        GoRoute(
          path: 'edit-profile',
          builder: (BuildContext context, GoRouterState state) {
            return const EditProfilePage();
          },
        ),
        GoRoute(
          path: 'withdrawl',
          builder: (BuildContext context, GoRouterState state) {
            return const WithdrawlPage();
          },
        ),
        GoRoute(
          path: 'checkout',
          builder: (BuildContext context, GoRouterState state) {
            var extra = state.extra as Map<String, dynamic>;
            var productDetail =
                extra['productDetail'] as List<ProductDetailResult>?;
            var addressData = extra['addressData'] as DeliveryAddressData?;
            return CheckoutPage(
              productDetail: productDetail,
              deliveryAddressData: addressData,
            );
          },
        ),
        GoRoute(
          path: 'meetup-location',
          builder: (BuildContext context, GoRouterState state) {
            return const MeetupLocationPage();
          },
        ),
        GoRoute(
          path: 'how-to-pay',
          builder: (BuildContext context, GoRouterState state) {
            var extra = state.extra as Map<String, dynamic>;
            var orderId = extra['orderId'] as String;
            return HowToPayPage(
              orderId: orderId,
            );
          },
        ),
        GoRoute(
          path: 'add-payment-method',
          builder: (BuildContext context, GoRouterState state) {
            return const AddPaymentMethodPage();
          },
        ),
        GoRoute(
          path: 'payment-method',
          builder: (BuildContext context, GoRouterState state) {
            return const PaymentMethodPage();
          },
        ),
        GoRoute(
          path: 'withdrawl-confirmation',
          builder: (BuildContext context, GoRouterState state) {
            return const WithdrawlConfirmationPage();
          },
        ),
        GoRoute(
          path: 'withdrawl-progress',
          builder: (BuildContext context, GoRouterState state) {
            return const WithdrawlProgressPage();
          },
        ),
        GoRoute(
            path: 'language',
            builder: (context, state) {
              var extra = state.extra as Map<String, dynamic>;
              var locale = extra['locale'] as String;
              return LanguagePage(
                locale: locale,
              );
            }),
        GoRoute(
            path: 'view-insight',
            builder: (context, state) {
              var extra = state.extra as Map<String, dynamic>;
              var product = extra['product'] as ProductData;
              return ViewInsightPage(
                product: product,
              );
            }),
        GoRoute(
            path: 'user-rating',
            builder: (context, state) {
              return const UserRatingPage();
            }),
      ],
    ),
  ],
);
