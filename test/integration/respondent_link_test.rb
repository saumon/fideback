require "test_helper"

class RespondentLinkTest < ActionDispatch::IntegrationTest
  setup do
    sign_in managers(:alice)
    @respondent = respondents(:rose)
    @campaign = @respondent.campaign
  end

  test "an invitable respondent has a copy button and the very link of the invitation email" do
    get campaign_path(@campaign)

    assert_select "##{dom_id(@respondent)} button[aria-label='Copier le lien de Rose Sondée']"
    link = css_select("##{dom_id(@respondent)} input.copy-link-field").first["value"]
    assert_includes RespondentMailer.invitation(@respondent).text_part.body.decoded, link
  end

  test "a respondent who submitted has neither button nor link" do
    @respondent.update!(submitted_at: Time.current)
    get campaign_path(@campaign)

    assert_select "##{dom_id(@respondent)} button[aria-label^='Copier le lien']", false
    assert_not_includes response.body, @respondent.token
  end

  test "no link on a campaign that no longer accepts answers" do
    [ { status: Campaign.statuses[:closed] }, { status: Campaign.statuses[:draft] }, { deadline_on: Date.yesterday } ].each do |change|
      @campaign.update_columns({ status: Campaign.statuses[:running], deadline_on: 30.days.from_now.to_date }.merge(change))
      get campaign_path(@campaign)

      assert_response :success
      assert_select "button[aria-label^='Copier le lien']", false
      @campaign.respondents.each { |respondent| assert_not_includes response.body, respondent.token }
    end
  end

  test "another manager's campaign reveals no link" do
    other = campaigns(:bobs_campaign).respondents.create!(name: "Zoé", email: "zoe@example.com")
    get campaign_path(other.campaign)

    assert_response :not_found
    assert_not_includes response.body, other.token
  end
end
