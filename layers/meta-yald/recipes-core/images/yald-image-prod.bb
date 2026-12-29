require recipes-core/images/yald-image-common.inc

# Set the root password to toor
inherit extrausers
EXTRA_USERS_PARAMS += "usermod -p '\$6\$cnS1MQVd07.jLdkj\$NgXwgR.LWtbi4qD3Drn6x0AQtVtX/CdfKPy1eJzuUC0YdD8s54fLAlsLm8vaoacAoqq6BHYGTAbUnAUNJKTOb1' root;"

# Do not want any of the sysext defaults set in bootc-image-base.
# Because :append was used, need to use an anonynous Python function
# (which runs after :append and :remove are evaluated) to completely
# wipe it.
python () {
    d.setVar('BOOTC_SYSEXT_IMAGES', '')
}
