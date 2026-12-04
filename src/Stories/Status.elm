module Stories.Status exposing (stories)

import Css exposing (backgroundColor)
import Html.Styled as Html
import Html.Styled.Attributes exposing (css)
import Nordea.Components.Status as Status
import Nordea.Resources.Colors as Color
import UIExplorer exposing (UI)
import UIExplorer.Styled exposing (styledStoriesOf)


stories : UI a b {}
stories =
    styledStoriesOf
        "Status"
        [ ( "Green"
          , \_ -> Status.green "Status" []
          , {}
          )
        , ( "Red"
          , \_ -> Status.red "Status" []
          , {}
          )
        , ( "Gray"
          , \_ -> Status.gray "Status" []
          , {}
          )
        , ( "Yellow"
          , \_ -> Status.yellow "Status" []
          , {}
          )
        , ( "Blue"
          , \_ -> Status.blue "Status" []
          , {}
          )
        , ( "Mixed"
          , \_ -> Status.partiallyFilled "Control prerequisites" Color.yellowStatus 60.0 []
          , {}
          )
        , ( "Small"
          , \_ -> Status.small Status.CloudBlue "Status" []
          , {}
          )
        , ( "Small Mixed"
          , \_ -> Status.smallPartiallyFilled "Control prerequisites" Color.yellowStatus Color.yellowStatusLight 60.0 []
          , {}
          )
        , ( "Small Mixed dark background"
          , \_ -> Html.div [ css [ backgroundColor Color.deepBlue ] ] [ Status.smallPartiallyFilled "Control prerequisites" Color.yellowStatus Color.yellowStatusLight 60.0 [] ]
          , {}
          )
        , ( "Small Mixed dark background"
          , \_ -> Html.div [ css [ backgroundColor Color.deepBlue ] ] [ Status.smallPartiallyFilled "Control prerequisites" Color.yellowStatus Color.yellowStatusLight 60.0 [] ]
          , {}
          )
        ]
