<?php

namespace Foo\Bar;
//^^^^^^^ @keyword.type

use Foo\Baz as Baaz;
//^ @keyword.import
//          ^^ @keyword.operator

class B extends A implements T
//    ^ @type
//      ^^^^^^^ @keyword
//                ^^^^^^^^^^ @keyword
{
  public function foo(): static {}
//^^^^^^ @keyword.modifier
//       ^^^^^^^^ @keyword.function
//                              ^^^^^^ @type.builtin
  private ?ShopifyOrderSnapshot $shopifyOrderSnapshot = null;
//^^^^^^^ @keyword.modifier
//         ^^^^^^^^^^^^^^^^^^^ @type
//                              ^^^^^^^^^^^^^^^^^^^^^ @variable
//                                                      ^^^^ @constant.builtin
    return [];
//  ^^^^^^ @keyword.return
}