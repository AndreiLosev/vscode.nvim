<?php

namespace App\Verification\Http\Requests;

use App\Verification\Data\VerifyData;
//^ @keyword.import
//  ^^^ @php.namespace
//      ^^^ @php.namespace
//              ^^^^^^^^^^ @type

class AfterCheckoutVerifyRequest extends BaseRequest implements VerifyData
//^^^^ @keyword.type
//                                  ^^^^^^^ @keyword
//                                            ^^^^^^^^^^^ @keyword
//                                                          ^^^^^^^^^^ @type
{
    use ShopifyVerifyParams, WithAuthorizeRequest;
//  ^^^ @keyword.import
//      ^^^^^^^^^^^^^^^^^^^ @type
//                           ^^^^^^^^^^^^^^^^^^^^ @type

    private ?ShopifyOrderSnapshot $shopifyOrderSnapshot = null;

    public function rules(): array
//  ^^^^^^ @keyword.modifier
//         ^^^^^^^^ @keyword.function
//                  ^^^^^ @function.method
//                           ^^^^^ @type.builtin
    {
        return [
            'platform_order_id' => 'required|string',
//          ^^^^^^^^^^^^^^^^^^^ @string
        ];
    }
}