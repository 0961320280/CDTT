<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class PaymentController extends Controller
{
    public function zalopayPay(Request $request)
    {
        $config = [
            "app_id"    => "YOUR_APP_ID", // Thay bằng app_id thật
            "key1"      => "YOUR_KEY1",   // Thay bằng key1 thật
            "endpoint"  => "https://sb-openapi.zalopay.vn/v2/create" // endpoint test
        ];

        $embeddata = [];
        $items = [];
        $transID = rand(1000000, 9999999);

        $order = [
            "app_id"       => $config["app_id"],
            "app_trans_id" => date("ymd") . "_" . $transID,
            "app_user"     => "user123",
            "app_time"     => round(microtime(true) * 1000),
            "amount"       => $request->amount,
            "item"         => json_encode($items, JSON_UNESCAPED_UNICODE),
            "description"  => "Thanh toán đơn hàng #" . $transID,
            "embed_data"   => json_encode($embeddata, JSON_UNESCAPED_UNICODE),
            "bank_code"    => "",
            "callback_url" => "https://your-backend.com/api/payment/zalopay/callback"
        ];

        $data = $order["app_id"] . "|" . $order["app_trans_id"] . "|" . $order["app_user"] . "|" . $order["amount"] . "|" . $order["app_time"] . "|" . $order["embed_data"] . "|" . $order["item"];
        $order["mac"] = hash_hmac("sha256", $data, $config["key1"]);

        $client = new \GuzzleHttp\Client();
        try {
            $response = $client->post($config["endpoint"], [
                'json' => $order
            ]);
            $body = json_decode($response->getBody(), true);
            \Log::info('ZaloPay response:', $body);

            if (isset($body['order_url'])) {
                return response()->json([
                    'success' => true,
                    'order_url' => $body['order_url']
                ]);
            } else {
                return response()->json([
                    'success' => false,
                    'message' => $body['return_message'] ?? 'Không nhận được order_url từ ZaloPay',
                    'zalopay_response' => $body
                ], 400);
            }
        } catch (\Exception $e) {
            \Log::error('ZaloPay error: ' . $e->getMessage());
            return response()->json([
                'success' => false,
                'message' => 'Lỗi khi kết nối ZaloPay: ' . $e->getMessage()
            ], 500);
        }
    }

    public function zalopayCallback(Request $request)
    {
        \Log::info('ZaloPay callback:', $request->all());
        return response()->json(['return_code' => 1, 'return_message' => 'success']);
    }
}

// Hướng dẫn cấu hình route (thêm vào routes/api.php):
// use App\Http\Controllers\PaymentController;
// Route::post('/payment/zalopay', [PaymentController::class, 'zalopayPay']);
// Route::post('/payment/zalopay/callback', [PaymentController::class, 'zalopayCallback']); 