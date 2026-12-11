# Included after the other proxy_set_header lines in each proxy_pass location of
# default.d/www.conf. Maps are in conf.d/upstream-header-limits.conf.
proxy_set_header Cookie                 $bu_up_cookie ;
proxy_set_header authenticated          $bu_up_authenticated ;
proxy_set_header user-details           $bu_up_user_details ;
proxy_set_header login                  $bu_up_login ;
proxy_set_header eduPersonPrincipalName $bu_up_edupersonprincipalname ;
proxy_set_header buPrincipal            $bu_up_buprincipal ;
proxy_set_header eduPersonAffiliation   $bu_up_edupersonaffiliation ;
proxy_set_header eduPersonEntitlement   $bu_up_edupersonentitlement ;
proxy_set_header X-CF-Shib-Handler      $bu_up_x_cf_shib_handler ;
proxy_set_header X-CF-Shib-Idp-Logout   $bu_up_x_cf_shib_idp_logout ;
proxy_set_header cloudfront-challenge   $bu_up_cloudfront_challenge ;
