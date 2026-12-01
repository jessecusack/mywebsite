---
# Leave the homepage title empty to use the site title
title: ''
date: 2022-10-24
type: landing

sections:
  - block: resume-biography
    id: about
    content:
      # A file name within `data/authors/`
      username: me
  - block: markdown
    content:
      text: |-
        ### Interests

        - Physical oceanography
        - Ice-ocean interaction
        - Flow-topography interaction
        - Turbulent mixing

        ### Education

        - PhD in Ocean and Earth Science, University of Southampton, 2018
        - MSc in Atmosphere, Oceans and Climate, University of Reading, 2013
        - MPhys Physics, University of Manchester, 2012
  - block: markdown
    id: projects
    content:
      title: Projects
      text: |-
        - Bottom boundary layer submesoscale dynamics off the coast of Vietnam
        - Ocean-driven ice melt at marine terminating glaicers
        - Submesoscale processes in mesoscale eddies
        - mixsea: a python module for turbulence analysis of ocean observations
  - block: gallery
    id: gallery
    content:
      title: Gallery
      album: media/albums/misc
    design:
      # The gallery component crashes if `design` is omitted
      layout: grid
      columns: 3
  - block: collection
    id: publications
    content:
      title: Recent Publications
      text: |-
        > [!NOTE]
        > Browse the [full list of publications](./publication/).
      filters:
        folders:
          - publication
        exclude_featured: true
    design:
      view: citation
  - block: markdown
    id: contact
    content:
      title: Contact
      text: |-
        [jesse.cusack@oregonstate.edu](mailto:jesse.cusack@oregonstate.edu)

        College of Earth, Ocean, and Atmospheric Sciences, Oregon State University, Corvallis, OR ([map](https://www.openstreetmap.org/?mlat=44.568221&mlon=-123.281027#map=17/44.568221/-123.281027))
---
