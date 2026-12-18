function switchTab(tabName) {

    document.querySelectorAll('.footer-pane')
        .forEach(function (x) {
            x.classList.remove('active');
        });

    document.querySelectorAll('.footer-tabs button')
        .forEach(function (x) {
            x.classList.remove('active');
        });

    document.getElementById('content-' + tabName)
        .classList.add('active');

    document.getElementById('tab-' + tabName)
        .classList.add('active');

    return false;
}


document.addEventListener("DOMContentLoaded", function () {

    const menuGroups = document.querySelectorAll(
        ".navbar-nav .group"
    );

    menuGroups.forEach(function (group) {

        const menuButton = group.querySelector(".menu-parent-link");

        if (!menuButton) return;

        menuButton.addEventListener("click", function (e) {

            if (window.innerWidth <= 991) {

                // Only toggle buttons, not links that navigate.
                if (menuButton.tagName === "BUTTON") {
                    e.preventDefault();
                } else {
                    return;
                }

                menuGroups.forEach(function (otherGroup) {
                    if (otherGroup !== group) {
                        otherGroup.classList.remove("menu-open");
                    }
                });

                group.classList.toggle("menu-open");
            }

        });

    });

});

