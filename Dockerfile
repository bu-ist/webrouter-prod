# These are all defined in the base image
#
FROM buist/websites-webrouter-base:2022.09.20

# for now this is our split and everything below this is for a different location
#
# the final default landscape should be test
ARG landscape=prod

# These files remains in the landscape specific CodePipeline area.
ADD maps/hosts.map.erb /etc/erb/nginx/hosts.map.erb
ADD maps /etc/nginx/maps

# Header limits for S3 website backends: see files/upstream-header-limits.conf.
# The base image's www.conf has no hook for extra proxy headers, so the include is
# added after the Host line of each proxy_pass location. The build stops if any
# proxy_pass location is left without it, or if the count differs from the five
# in base 2022.09.20.
ADD files/upstream-header-limits.conf /etc/nginx/conf.d/upstream-header-limits.conf
ADD files/upstream-header-limits.inc /etc/nginx/upstream-header-limits.inc
RUN f=/etc/erb/nginx/default.d/www.conf.erb \
  && sed -i 's|^\( *\)proxy_set_header Host \$backend_hostheader ;$|&\n\1include /etc/nginx/upstream-header-limits.inc ;|' "$f" \
  && n_inc="$(grep -c 'include /etc/nginx/upstream-header-limits.inc ;' "$f" || true)" \
  && n_pass="$(grep -c 'proxy_pass ' "$f" || true)" \
  && if [ "$n_inc" != "$n_pass" ] || [ "$n_inc" != 5 ]; then \
       echo "upstream-header-limits: $n_inc includes for $n_pass proxy_pass lines in $f; check the base image's www.conf.erb" >&2; exit 1; \
     fi

# Page for nginx's 494 (request header or cookie too large): see files/header-too-large.conf.
ADD files/header-too-large.conf /etc/nginx/default.d/header-too-large.conf
ADD files/html/header-too-large.html /usr/share/nginx/html/_errors/header-too-large.html
