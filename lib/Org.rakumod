unit class Org;

use Air::Functional :BASE;
use Air::Base;
use Air::Plugin::Hilite;

use Org::Home;
use Org::Community;
use Org::Install;
use Org::Learn;
use Org::Tools;
use Org::Source;
use Org::HTML404;
use Org::Theme;

my @tools = [Analytics.new: :provider(Umami), :key<bd5ca56b-3bad-47c7-b0a1-73ba5c3b5713>,];

my &basepage = &page.assuming(
    title       => 'Raku®',
    description => 'The Raku® programming language.',
    footer      =>  footer [
        hr;
        p safe Q|
            Hypered with <a href="https://htmx.org" target="_blank">htmx</a>.
            Aloft on <a href="https://harcstack.org" target="_blank"><b>&Aring;ir</b></a>.
            Constructed in <a href="https://cro.raku.org" target="_blank">cro</a>.
            Written in <a href="https://raku.org" target="_blank">raku</a>.
            &nbsp;&amp;&nbsp;
            Styled by <a href="https://picocss.com" target="_blank">picocss</a>.
        |;
        p safe 'Please report any issues with this site at <a href="https://github.com/Raku/raku.org" target="_blank">Raku/raku.org</a>.';
        p safe 'The Raku® Programming Language';
    ],
);

# https://commons.wikimedia.org/wiki/File:Butterfly_bottom_PSF_transparent.gif
my $shadow = background( :src</img/Butterfly_bottom_PSF_transparent.gif>, :rotate(-9), :height<360px> );

my Page $home      = home-page      &basepage, $shadow;
my Page $community = community-page &basepage, $shadow;
my Page $install   = install-page   &basepage, $shadow;
my Page $learn     = learn-page     &basepage, $shadow;
my Page $tools     = tools-page     &basepage, $shadow;
my Page $source    = source-page    &basepage, $shadow;
my Page $html404   = html404-page   &basepage, $shadow;

my Page @pages = [$home, $community, $learn, $install, $tools, $source, $html404];

my Nav $nav =
    nav
        logo => (
            span a :href<https://raku.org>, :target<_self>, :style("display: flex; align-items: center; gap: 0.5rem; text-decoration: none;"),
            [
                img :src</img/camelia-logo.png>, :width<60px>,
                :title('Hi, my name is Camelia. I\'m the spokesbug for the Raku Programming Language. Raku has been developed by a team of dedicated and enthusiastic open source volunteers, and continues to be developed. You can help too. The only requirement is that you know how to be nice to all kinds of people (and butterflies).');
                p :style("margin:0"),"Raku®";
            ]
        ),
        :widgets[lightdark],
        [
            :$community,
            :$learn,
            :$tools,
            docs      => (external :href<https://docs.raku.org>),
            modules   => (external :href<https://raku.land>),
            :$source,
            :$install,
        ];

{ .nav = $nav } for @pages;

my Redirect @redirects = [
    fun       => '/community',
    ofun      => '/community',
    download  => '/install',
];

our $site =
    site
        :theme-color<pink>, :bold-color<inherit>,
        :register[Air::Plugin::Hilite.new, Tabs.new, Home::Buttabs.new, Install::EngineTabs.new,
                  Background.new, Dashboard.new, Panel.new, LightDark.new,
                  Theme.new],
        :@tools, :$html404, :@redirects,
        :@pages,
;

=begin pod

=head1 AUTHOR

librasteve <librasteve@furnival.net>

=head1 COPYRIGHT AND LICENSE

Copyright 2026 Stephen Roe

This library is free software; you can redistribute it and/or modify it under the Artistic License 2.0.

=end pod
